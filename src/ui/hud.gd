class_name GameHud
extends CanvasLayer

signal fading_animation_finished

@export var hide_time: int = 3
@export var hide_cooldown_time: int = 2

var use_texture := preload("res://ui/hotbar/assets/buttons/use_button.png")
var use_texture_pressed := preload("res://ui/hotbar/assets/buttons/use_button_pressed.png")
var place_texture := preload("res://ui/hotbar/assets/buttons/place_button.png")
var place_texture_pressed := preload("res://ui/hotbar/assets/buttons/place_button_pressed.png")
var pickup_texture := preload("res://ui/hotbar/assets/buttons/pickup_button.png")
var pickup_texture_pressed := preload("res://ui/hotbar/assets/buttons/pickup_button_pressed.png")

var hide_toggled: bool = false
var last_slot := 0
var is_backpack_open := false

var pickup_item: Array[PlaceItem] = []

#temp
var evidence_helper: EvidenceHelper

@onready var button_container: Control = $ButtonContainer
@onready var container := $Hotbar/ItemSlotContainer
@onready var use_button: BetterButton = $ButtonContainer/UseButton
@onready var run_button: BetterButton = $ButtonContainer/RunButton
@onready var color_rect: ColorRect = $ColorRect
@onready var hiding_timer: Timer = $ButtonContainer/HideButton/HidingTimer
@onready var hiding_cooldown: Timer = $ButtonContainer/HideButton/HidingCooldown
@onready var hide_button: BetterButton = $ButtonContainer/HideButton
@onready var transition_rect: ColorRect = $TransitionRect
@onready var transition_player: AnimationPlayer = $TransitionPlayer
@onready var active_item_hud: Control = $ActiveItemHud
@onready var virtual_joystick: VirtualJoystick = $VirtualJoystick
@onready var hotbar: Control = $Hotbar
@onready var endurance_status: TextureProgressBar = $EnduranceStatus
@onready var ingame_menu: MarginContainer = $IngameMenu
@onready var backpack_overlay: ColorRect = $BackpackOverlay
@onready var backpack: Backpack = $BackpackOverlay/Backpack
@onready var backpack_button: BetterButton = $ButtonContainer/BackpackButton
@onready var hp_bar: TextureProgressBar = $HPBar
@onready var filtered_ghosts_con: VBoxContainer = $HBoxContainer/FilteredGhosts
@onready var phone : Control = $Phone


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	evidence_helper = EvidenceHelper.new()
	Global.virtual_joystick = $VirtualJoystick
	ItemManager.clear_inventory()
	Global.player_could_pickup.connect(_on_player_could_pickup)
	Global.endurance_status = $EnduranceStatus
	Global.player_hp = $HPBar
	Global.item_hud = $ActiveItemHud
	ItemManager.inventory_updated.connect(update_hotbar)
	update_hotbar()
	transition_rect.visible = false
	Global.items_enabled = true
	evidence_helper.filtered_ghosts_changed.connect(_on_filtered_ghosts_changed)
	evidence_helper.update_filter()
	phone.hide()
	show_ui()

func _process(_delta: float) -> void:
	if(Global.in_hiding_area && Global.is_hiding_possible):
		hide_button.visible = true
	else:
		hide_button.visible = false

	if Global.is_at_backpack:
		backpack_button.show()
	else:
		backpack_button.hide()


func _input(event: InputEvent) -> void:
	if Global.items_enabled:
		if event.is_action_pressed("hotbar_1"):
			ItemManager.active_slot_index = 0
			update_hotbar()
		if event.is_action_pressed("hotbar_2"):
			ItemManager.active_slot_index = 1
			update_hotbar()
		if event.is_action_pressed("hotbar_3"):
			ItemManager.active_slot_index = 2
			update_hotbar()
		if event.is_action_pressed("hotbar_4"):
			ItemManager.active_slot_index = 3
			update_hotbar()
		if event.is_action_pressed("item_next"):
			ItemManager.active_slot_index = (ItemManager.active_slot_index + 1) % 4
			update_hotbar()
		if event.is_action_pressed("item_prev"):
			ItemManager.active_slot_index = (ItemManager.active_slot_index + 4 - 1) % 4
			update_hotbar()
		if event.is_action_pressed("use_item"):
			var item := ItemManager.inventory[ItemManager.active_slot_index]
			if item:
				item.activate()
				update_hotbar()
			elif !pickup_item.is_empty():
				if (pickup_item.front() as PlaceItem).pickup():
					pickup_item.pop_front()
	if (event.is_action_pressed("hide_key") && Global.is_hiding_possible && (
			Global.in_hiding_area && !Global.ghost.line_of_sight)):
		_on_hide_button_pressed()

	if (OS.has_feature("editor") or Global.is_at_backpack) and (
			event.is_action_pressed("open_backpack")):
		if is_backpack_open:
			close_backpack()
		else:
			open_backpack()

	if (event.is_action_pressed("phone")):
		if !phone.visible:
			open_phone()
		else:
			close_phone()

# empty and rebuild hotbar
func update_hotbar() -> void:
	# remove ui scene of last active item
	if ItemManager.inventory[last_slot]:
		ItemManager.inventory[last_slot].teardown()
	last_slot = ItemManager.active_slot_index

	# remove all item slots
	_clear_hotbar()
	# add item slots
	for i in range(ItemManager.inventory_size):
		var slot: ItemSlot = Global.item_slot.instantiate()
		slot.slot_index = i
		container.add_child(slot)
		slot.setup()
		var item: Item = ItemManager.inventory[i]
		if not is_backpack_open and i == ItemManager.active_slot_index:
			slot.set_active()
			if item != null:
				item.setup()
				if (
					item.type == ItemManager.ItemType.USEABLE
					and (not item.effect is ExorcismEffect or
					not ItemManager.exorcism_cooldown_time or
					ItemManager.exorcism_cooldown_time.time_left <= 0)
				):
					use_button.texture_normal = use_texture
					use_button.texture_pressed = use_texture_pressed
					use_button.show()
				elif item.type == ItemManager.ItemType.PLACEABLE:
					use_button.texture_normal = place_texture
					use_button.texture_pressed = place_texture_pressed
					use_button.show()
			else:
				if !pickup_item.is_empty():
					use_button.texture_normal = pickup_texture
					use_button.texture_pressed = pickup_texture_pressed
					use_button.show()
				else:
					use_button.hide()


func _clear_hotbar() -> void:
	use_button.hide()
	while container.get_child_count() > 0:
		var child := container.get_child(0)
		container.remove_child(child)
		child.queue_free()


func _on_use_button_pressed() -> void:
	var item: Item = ItemManager.inventory[ItemManager.active_slot_index]
	if item:
		item.activate()
		update_hotbar()
	elif !pickup_item.is_empty():
		if (pickup_item.front() as PlaceItem).pickup():
			pickup_item.pop_front()


func _on_ingame_menu_game_paused(paused: bool) -> void:
	if paused:
		color_rect.show()
	else:
		color_rect.hide()


func _on_run_button_toggled(is_toggled: bool) -> void:
	var event := InputEventAction.new()
	event.action = "move_run"
	event.pressed = is_toggled
	Input.parse_input_event(event)


func _on_player_could_pickup(can_pickup: bool, placed_item: PlaceItem) -> void:
	if can_pickup:
		pickup_item.push_back(placed_item)
	else:
		var item := pickup_item.find(placed_item)
		if item >= 0:
			pickup_item.remove_at(item)
	update_hotbar()


func _on_player_running_ended() -> void:
	if run_button.button_pressed:
		run_button.emit_action()


func fade_to_black() -> void:
	transition_rect.visible = true
	transition_player.play("fade_to_black")

func fade_from_black() -> void:
	transition_rect.visible = true
	transition_player.play("fade_from_black")

func _on_transition_player_animation_finished(anim_name: String) -> void:
	transition_rect.visible = false
	if(anim_name == "fade_to_black" || "fade_from_black"):
		fading_animation_finished.emit()


func _on_hiding_cooldown_timeout() -> void:
	Global.is_hiding_possible = true


func _on_hiding_timer_timeout() -> void:
	_on_hide_button_pressed()
	Global.is_hiding_possible = false


func _on_hide_button_pressed() -> void:
	hide_toggled = !hide_toggled
	if hide_toggled:
		hide_button.texture_normal = load("res://ui/assets/leave_button.png")
	else:
		hide_button.texture_normal = load("res://ui/assets/hide_button.png")
	Global.player.hiding(!hide_toggled)

func open_backpack() -> void:
	hp_bar.hide()
	virtual_joystick.hide()
	endurance_status.hide()
	ingame_menu.hide()
	button_container.hide()
	hotbar.hide()
	Global.items_enabled = false
	Global.player_controles_enabled = false
	is_backpack_open = true
	update_hotbar()
	ItemManager.active_backpack_slot_index = 0
	backpack.set_process_input(true)
	backpack_overlay.show()
	ItemManager.storage_updated.emit()

func close_backpack() -> void:
	virtual_joystick.show()
	endurance_status.show()
	ingame_menu.show()
	button_container.show()
	backpack.set_process_input(false)
	backpack_overlay.hide()
	hotbar.show()
	hp_bar.show()
	Global.items_enabled = true
	Global.player_controles_enabled = true
	is_backpack_open = false
	update_hotbar()

func hide_ui() -> void:
	hp_bar.hide()
	virtual_joystick.hide()
	endurance_status.hide()
	ingame_menu.hide()
	button_container.hide()
	hotbar.hide()
	Global.items_enabled = false
	Global.player_controles_enabled = false
	#is_backpack_open = true
	update_hotbar()
	#ItemManager.active_backpack_slot_index = 0
	#backpack.set_process_input(true)
	#backpack_overlay.show()
	#ItemManager.storage_updated.emit()


func show_ui() -> void:
	hp_bar.show()
	virtual_joystick.show()
	endurance_status.show()
	ingame_menu.show()
	button_container.show()
	hotbar.show()
	Global.items_enabled = true
	Global.player_controles_enabled = true
	#is_backpack_open = true
	update_hotbar()


func open_phone() -> void:
	phone.show()
	hide_ui()

func close_phone() -> void:
	phone.hide()
	show_ui()

func _on_backpack_button_on_action() -> void:
	open_backpack()


func _on_backpack_closed() -> void:
	close_backpack()


func _on_filtered_ghosts_changed(filtered_ghosts: Array[EvidenceHelper.GhostPossibility]) -> void:
	for child in filtered_ghosts_con.get_children():
		filtered_ghosts_con.remove_child(child)
		child.queue_free()
	for filter_ghost: EvidenceHelper.GhostPossibility in filtered_ghosts:
		var ghost_label := Label.new()
		ghost_label.name = filter_ghost.name + "Label"
		ghost_label.text = filter_ghost.name
		ghost_label.add_theme_font_override("Superstar",\
				preload("res://items/thermometer/assets/superstar_memesbruh03.ttf"))
		ghost_label.add_theme_font_size_override("Superstar", 16)
		if filter_ghost.is_possible:
			ghost_label.add_theme_color_override("font_color", Color(0.0,1.0,0.0,1.0))
		else:
			ghost_label.add_theme_color_override("font_color", Color(1.0,0.0,0.0,1.0))
		filtered_ghosts_con.add_child(ghost_label)


func _on_is_emf_5_toggled(toggled_on: bool) -> void:
	if toggled_on:
		evidence_helper.add_evidence(EvidenceHelper.Evidence.IS_EMF5)
	else:
		evidence_helper.remove_evidence(EvidenceHelper.Evidence.IS_EMF5)
func _on_is_freezing_toggled(toggled_on: bool) -> void:
	if toggled_on:
		evidence_helper.add_evidence(EvidenceHelper.Evidence.IS_FREEZING)
	else:
		evidence_helper.remove_evidence(EvidenceHelper.Evidence.IS_FREEZING)
func _on_is_heating_toggled(toggled_on: bool) -> void:
	if toggled_on:
		evidence_helper.add_evidence(EvidenceHelper.Evidence.IS_HEATING)
	else:
		evidence_helper.remove_evidence(EvidenceHelper.Evidence.IS_HEATING)
func _on_is_writing_toggled(toggled_on: bool) -> void:
	if toggled_on:
		evidence_helper.add_evidence(EvidenceHelper.Evidence.IS_WRITING)
	else:
		evidence_helper.remove_evidence(EvidenceHelper.Evidence.IS_WRITING)
func _on_is_uv_toggled(toggled_on: bool) -> void:
	if toggled_on:
		evidence_helper.add_evidence(EvidenceHelper.Evidence.IS_UV)
	else:
		evidence_helper.remove_evidence(EvidenceHelper.Evidence.IS_UV)
func _on_is_quija_toggled(toggled_on: bool) -> void:
	if toggled_on:
		evidence_helper.add_evidence(EvidenceHelper.Evidence.IS_OUIJA)
	else:
		evidence_helper.remove_evidence(EvidenceHelper.Evidence.IS_OUIJA)
