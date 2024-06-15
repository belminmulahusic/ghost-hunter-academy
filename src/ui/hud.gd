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
@onready var input_panel: InputPanel = $InputPanel


func _init() -> void:
	Input.connect("joy_connection_changed", _on_joy_connection_changed)


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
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
	Global.input_panel = input_panel
# show input hints or buttons when needed
	if DisplayServer.is_touchscreen_available():
		button_container.show()
		input_panel.hide()
	if Global.is_joy_connected:
		button_container.hide()
		input_panel.show()
	input_panel.add_input_hint("move_run", "Run")
	input_panel.add_input_hint("item_next", "Next Item")
	input_panel.add_input_hint("item_prev", "Previous Item")

func _process(_delta: float) -> void:
	if(Global.in_hiding_area && Global.is_hiding_possible):
		input_panel.change_action_label("hide_key", "Hide")
		if !Global.is_joy_connected:
			hide_button.show()
	else:
		input_panel.remove_input_hint("hide_key")
		if !Global.is_joy_connected:
			hide_button.hide()

	if Global.is_at_backpack:
		input_panel.change_action_label("open_backpack", "Open backpack")
		if !Global.is_joy_connected:
			backpack_button.show()
	else:
		input_panel.remove_input_hint("open_backpack")
		if !Global.is_joy_connected:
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
					if !Global.is_hiding:
						input_panel.change_action_label("use_item", "Use")
					use_button.texture_normal = use_texture
					use_button.texture_pressed = use_texture_pressed
					use_button.show()
				elif item.type == ItemManager.ItemType.PLACEABLE:
					if !Global.is_hiding:
						input_panel.change_action_label("use_item", "Place")
					use_button.texture_normal = place_texture
					use_button.texture_pressed = place_texture_pressed
					use_button.show()
				elif item.type == ItemManager.ItemType.UIONLY:
					input_panel.remove_input_hint("use_item")
			else:
				if !pickup_item.is_empty() && !Global.is_hiding:
					input_panel.change_action_label("use_item", "Pick up")
					use_button.texture_normal = pickup_texture
					use_button.texture_pressed = pickup_texture_pressed
					use_button.show()
				else:
					input_panel.remove_input_hint("use_item")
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
		if !Global.is_hiding && (pickup_item.front() as PlaceItem).pickup():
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
		input_panel.hide_all()
		input_panel.change_action_label("hide_key", "Leave")
		hide_button.texture_normal = load("res://ui/assets/leave_button.png")
	else:
		input_panel.remove_input_hint("hide_key")
		input_panel.show_all()
		hide_button.texture_normal = load("res://ui/assets/hide_button.png")
	Global.player.hiding(!hide_toggled)

func open_backpack() -> void:
	input_panel.hide_all()
	input_panel.change_action_label("open_backpack", "Close backpack")
	input_panel.add_input_hint("ui_up", "Item Up")
	input_panel.add_input_hint("ui_down", "Item Down")
	input_panel.add_input_hint("ui_right", "Item Right")
	input_panel.add_input_hint("ui_left", "Item Left")
	input_panel.add_input_hint("assign_hotbar_1", "Swap Slot 1")
	input_panel.add_input_hint("assign_hotbar_2", "Swap Slot 2")
	input_panel.add_input_hint("assign_hotbar_3", "Swap Slot 3")
	input_panel.add_input_hint("assign_hotbar_4", "Swap Slot 4")
	hp_bar.hide()
	virtual_joystick.hide()
	endurance_status.hide()
	ingame_menu.hide()
	if !Global.is_joy_connected:
		button_container.hide()
	hotbar.hide()
	Global.items_enabled = false
	Global.player_controls_enabled = false
	is_backpack_open = true
	update_hotbar()
	backpack.hotbar_active = false
	ItemManager.active_backpack_slot_index = 0
	backpack.set_process_input(true)
	backpack_overlay.show()
	ItemManager.storage_updated.emit()

func close_backpack() -> void:
	if Global.is_joy_connected || !DisplayServer.is_touchscreen_available():
		input_panel.show()
	input_panel.change_action_label("open_backpack", "Open backpack")
	input_panel.remove_input_hint("ui_up")
	input_panel.remove_input_hint("ui_down")
	input_panel.remove_input_hint("ui_right")
	input_panel.remove_input_hint("ui_left")
	input_panel.remove_input_hint("assign_hotbar_1")
	input_panel.remove_input_hint("assign_hotbar_2")
	input_panel.remove_input_hint("assign_hotbar_3")
	input_panel.remove_input_hint("assign_hotbar_4")
	input_panel.show_all()
	if Global.is_joy_connected:
		virtual_joystick.show()
	endurance_status.show()
	ingame_menu.show()
	if !Global.is_joy_connected:
		button_container.show()
	backpack.set_process_input(false)
	backpack_overlay.hide()
	hotbar.show()
	hp_bar.show()
	Global.items_enabled = true
	Global.player_controls_enabled = true
	is_backpack_open = false
	update_hotbar()


func _on_backpack_button_on_action() -> void:
	open_backpack()


func _on_backpack_closed() -> void:
	close_backpack()


func _on_joy_connection_changed(_device: int, _connected: bool) -> void:
	if virtual_joystick.check_connected_devices():
		button_container.hide()
		input_panel.show()
	else:
		button_container.show()
		input_panel.hide()
