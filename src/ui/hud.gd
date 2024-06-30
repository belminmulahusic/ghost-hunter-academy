class_name GameHud
extends CanvasLayer

signal fading_animation_finished

@export var hiding_time: float
@export var hiding_recharge_speed: float

var use_texture := preload("res://ui/hotbar/assets/buttons/use_button.png")
var use_texture_pressed := preload("res://ui/hotbar/assets/buttons/use_button_pressed.png")
var place_texture := preload("res://ui/hotbar/assets/buttons/place_button.png")
var place_texture_pressed := preload("res://ui/hotbar/assets/buttons/place_button_pressed.png")
var pickup_texture := preload("res://ui/hotbar/assets/buttons/pickup_button.png")
var pickup_texture_pressed := preload("res://ui/hotbar/assets/buttons/pickup_button_pressed.png")
var phone_open := preload("res://ui/assets/phone_button.png")
var phone_open_toggled := preload("res://ui/assets/phone_button_toggled.png")

var hide_toggled: bool = false
var is_backpack_open: bool = false
var last_slot := 0
var pickup_item: Array[PlaceItem] = []
var evidence_helper: EvidenceHelper
var phone_animation_finished: bool = true
var carpets_loaded := true
var reopen_phone := false
var reopen_backpack := false
var playerhelp_has_opened := false

var active_button_container: ButtonContainer
var active_virtual_joystick: VirtualJoystick
var remaining_hiding_time: float

@onready var button_container_left: ButtonContainer = $ButtonContainerLeft
@onready var button_container_right: ButtonContainer = $ButtonContainerRight

@onready var virtual_joystick_right: VirtualJoystick = $VirtualJoystickRight
@onready var virtual_joystick_left: VirtualJoystick = $VirtualJoystickLeft

@onready var container := $Hotbar/ItemSlotContainer
@onready var transition_rect: ColorRect = $TransitionRect
@onready var transition_player: AnimationPlayer = $TransitionPlayer
@onready var active_item_hud: Control = $ActiveItemHud
@onready var hotbar: Control = $Hotbar
@onready var endurance_status: TextureProgressBar = $EnduranceStatus
@onready var backpack_overlay: ColorRect = $BackpackOverlay
@onready var backpack: Backpack = $BackpackOverlay/Backpack
@onready var hp_bar: TextureProgressBar = $HPBar
@onready var phone: Phone = $Phone
@onready var phone_button: TouchScreenButton = $phone_menu/open_phone
@onready var input_panel: InputPanel = $InputPanel
@onready var item_name_display: Label = $ItemNameDisplay
@onready var text_overlay: TextOverlay = $text_overlay
@onready var effects_player : AnimationPlayer = $EffectPlayer
@onready var pulse_effect : TextureRect = $pulse_effect
@onready var proximity_control : Control = $Control
@onready var player_help: Control = $PlayerHelp
@onready var help_button: Control = $help_menu


func _init() -> void:
	Input.connect("joy_connection_changed", _on_joy_connection_changed)


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	evidence_helper = EvidenceHelper.new()
	active_button_container = (
		button_container_right if Settings.left_oriented else button_container_left
	)
	active_virtual_joystick = (
		virtual_joystick_left if Settings.left_oriented else virtual_joystick_right
	)

	if (
		DisplayServer.is_touchscreen_available()
		and not active_virtual_joystick.check_connected_devices()
	):
		active_virtual_joystick.show()
		active_virtual_joystick.set_process_input(true)

	Settings.left_oriented_setting_changed.connect(_on_orientation_changed)
	Settings.player_hint_setting_changed.connect(_on_input_hint_changed)
	Global.player_could_pickup.connect(_on_player_could_pickup)
	Global.endurance_status = $EnduranceStatus
	Global.player_hp = $HPBar
	Global.item_hud = $ActiveItemHud
	Global.disable_ui = false
	Global.inventory_updated.connect(_update_hotbar)
	Global.hide_ui.connect(_on_hide_ui)
	transition_rect.visible = false
	Global.items_enabled = true
	evidence_helper.update_filter()
	phone.hud_node = self
	show_common_ui_elements()
	Global.input_panel = input_panel
# show input hints or buttons when needed
	_on_joy_connection_changed(0, false)
	remaining_hiding_time = hiding_time

func _process(delta: float) -> void:
	if(Global.in_hiding_area && Global.is_hiding_possible):
		if !Global.is_hiding:
			input_panel.change_action_label("hide_key", "Hide")
		if !Global.is_joy_connected && DisplayServer.is_touchscreen_available():
			active_button_container.hide_button.show()
	else:
		input_panel.remove_input_hint("hide_key")
		if !Global.is_joy_connected:
			active_button_container.hide_button.hide()

	if Global.is_at_backpack:
		input_panel.change_action_label("open_backpack", "Open backpack")
		if !Global.is_joy_connected && DisplayServer.is_touchscreen_available():
			active_button_container.backpack_button.show()
	else:
		input_panel.remove_input_hint("open_backpack")
		if !Global.is_joy_connected:
			active_button_container.backpack_button.hide()

	if Global.is_hiding:
		print(remaining_hiding_time)
		remaining_hiding_time = active_button_container.hiding_timer.time_left
		print("done", remaining_hiding_time)
		Global.current_level.set_hiding_carpets(remaining_hiding_time / hiding_time)

	if !Global.is_hiding && !carpets_loaded:
		if remaining_hiding_time != hiding_time:
			remaining_hiding_time += delta * hiding_recharge_speed
			if remaining_hiding_time > hiding_time:
				remaining_hiding_time = hiding_time
		Global.current_level.set_hiding_carpets(remaining_hiding_time / hiding_time)

func _input(event: InputEvent) -> void:
	if Global.disable_ui:
		return
	if Global.items_enabled:
		if event.is_action_pressed("hotbar_1"):
			Global.player.inventory.active_slot_index = 0
			_update_hotbar()
		if event.is_action_pressed("hotbar_2"):
			Global.player.inventory.active_slot_index = 1
			_update_hotbar()
		if event.is_action_pressed("hotbar_3"):
			Global.player.inventory.active_slot_index = 2
			_update_hotbar()
		if event.is_action_pressed("hotbar_4"):
			Global.player.inventory.active_slot_index = 3
			_update_hotbar()
		if event.is_action_pressed("item_next"):
			Global.player.inventory.active_slot_index = (Global.player.inventory.active_slot_index + 1) % 4
			_update_hotbar()
		if event.is_action_pressed("item_prev"):
			Global.player.inventory.active_slot_index = (
				Global.player.inventory.active_slot_index + 4 - 1) % 4
			_update_hotbar()
		if event.is_action_pressed("use_item"):
			var item := Global.player.inventory.inventory[Global.player.inventory.active_slot_index]
			if item:
				item.activate()
				_update_hotbar()
			elif !pickup_item.is_empty():
				if (pickup_item.front() as PlaceItem).pickup():
					pickup_item.pop_front()
	if (
		event.is_action_pressed("hide_key")
		&& Global.is_hiding_possible
		&& (Global.in_hiding_area && !Global.ghost.line_of_sight)
	):
		_on_hide_button_pressed()

	if (
		(OS.has_feature("editor") or Global.is_at_backpack)
		and (event.is_action_pressed("open_backpack"))
	):
		if !Global.is_phone_open:
			if is_backpack_open:
				close_backpack()
			else:
				open_backpack()

	if event.is_action_pressed("open_help"):
		if !Global.is_playerhelp_open:
			open_playerhelp()
		else:
			close_playerhelp()

	if event.is_action_pressed("phone") && phone_animation_finished:
		if !Global.is_phone_open:
			open_phone()
		else:
			close_phone()


# empty and rebuild hotbar
func _update_hotbar() -> void:
	# remove ui scene of last active item
	if Global.player.inventory.inventory[last_slot]:
		Global.player.inventory.inventory[last_slot].teardown()
	last_slot = Global.player.inventory.active_slot_index

	# remove all item slots
	_clear_hotbar()
	# add item slots
	for i in range(Global.player.inventory.inventory.size()):
		var slot: ItemSlot = Global.item_slot.instantiate()
		slot.slot_index = i
		container.add_child(slot)
		slot.setup()
		var item: Item = Global.player.inventory.inventory[i]
		if not is_backpack_open and i == Global.player.inventory.active_slot_index:
			slot.set_active()
			if item != null:
				item_name_display.text = item.name
				item_name_display.show()
				item.setup()
				if (
					item.type == Item.ItemType.USEABLE
					and (
						not item.effect is ExorcismEffect
						or Global.player.exorcism_timer.is_stopped()
					)
				):
					if !Global.is_hiding:
						input_panel.change_action_label("use_item", "Use")
					active_button_container.use_button.texture_normal = use_texture
					active_button_container.use_button.texture_pressed = use_texture_pressed
					active_button_container.use_button.show()
				elif item.type == Item.ItemType.PLACEABLE:
					if !Global.is_hiding:
						input_panel.change_action_label("use_item", "Place")
					active_button_container.use_button.texture_normal = place_texture
					active_button_container.use_button.texture_pressed = place_texture_pressed
					active_button_container.use_button.show()
				elif item.type == Item.ItemType.UIONLY:
					input_panel.remove_input_hint("use_item")
			else:
				item_name_display.hide()
				if !pickup_item.is_empty() && !Global.is_hiding:
					input_panel.change_action_label("use_item", "Pick up")
					active_button_container.use_button.texture_normal = pickup_texture
					active_button_container.use_button.texture_pressed = pickup_texture_pressed
					active_button_container.use_button.show()
				else:
					input_panel.remove_input_hint("use_item")
					active_button_container.use_button.hide()


func _clear_hotbar() -> void:
	active_button_container.use_button.hide()
	while container.get_child_count() > 0:
		var child := container.get_child(0)
		container.remove_child(child)
		child.queue_free()

func _on_hide_ui(_hide: bool) -> void:
	Global.disable_ui = _hide
	if _hide:
		hide_common_ui_elements()
		phone_button.hide()
	else:
		show_common_ui_elements()
		phone_button.show()

func _on_use_button_pressed() -> void:
	var item: Item = Global.player.inventory.inventory[Global.player.inventory.active_slot_index]
	if item:
		item.activate()
		_update_hotbar()
	elif !pickup_item.is_empty():
		if !Global.is_hiding && (pickup_item.front() as PlaceItem).pickup():
			pickup_item.pop_front()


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
	_update_hotbar()


func _on_player_running_ended() -> void:
	if active_button_container.run_button.button_pressed:
		active_button_container.run_button.emit_action()


func fade_to_black() -> void:
	transition_rect.visible = true
	transition_player.play("fade_to_black")


func fade_from_black() -> void:
	transition_rect.visible = true
	transition_player.play("fade_from_black")


func _on_transition_player_animation_finished(anim_name: String) -> void:
	transition_rect.visible = false
	if anim_name == "fade_to_black" || "fade_from_black":
		fading_animation_finished.emit()

func _on_hiding_timer_timeout() -> void:
	if hide_toggled:
		_on_hide_button_pressed()


func _on_hide_button_pressed() -> void:
	hide_toggled = !hide_toggled
	fade_to_black()
	await fading_animation_finished

	if hide_toggled:
		input_panel.hide_all()
		input_panel.change_action_label("hide_key", "Leave")
		active_button_container.hide_button.texture_normal = load(
			"res://ui/assets/leave_button.png"
		)
		_entering_hiding()

	else:
		_leaving_hiding()
		input_panel.remove_input_hint("hide_key")
		input_panel.show_all()
		active_button_container.hide_button.texture_normal = load("res://ui/assets/hide_button.png")

	Global.player.toggle_hiding(hide_toggled)
	fade_from_black()
	await fading_animation_finished


func _entering_hiding() -> void:
	Global.is_hiding = true
	Global.items_enabled = false
	Global.player_controls_enabled = false
	active_item_hud.hide()
	active_virtual_joystick.hide()
	active_button_container.use_button.hide()
	active_button_container.run_button.hide()
	hotbar.hide()
	help_button.hide()
	item_name_display.hide()
	phone_button.hide()
	endurance_status.hide()
	active_button_container.hiding_timer.start(remaining_hiding_time)


func _leaving_hiding() -> void:
	active_button_container.hiding_timer.stop()
	Global.is_hiding = false
	Global.items_enabled = true
	Global.player_controls_enabled = true
	active_item_hud.show()
	if !Global.is_joy_connected && DisplayServer.is_touchscreen_available():
		active_virtual_joystick.show()
	active_button_container.use_button.show()
	active_button_container.run_button.show()
	hotbar.show()
	phone_button.show()
	help_button.show()
	endurance_status.show()
	carpets_loaded = false
	_update_hotbar()

func open_playerhelp() -> void:
	if is_backpack_open:
		close_backpack()
		reopen_backpack = true
	if Global.is_phone_open:
		close_phone()
		reopen_phone = true
	if Global.is_hiding:
		return

	hide_common_ui_elements()
	set_process_input(false)
	player_help.set_process_input(true)

	if Global.is_joy_connected || !DisplayServer.is_touchscreen_available():
		input_panel.hide()
	input_panel.hide_all()
	phone_button.hide()
	help_button.hide()
	input_panel.change_action_label("open_help", "Close Help")
	input_panel.add_input_hint("ui_up", "Item Up")
	input_panel.add_input_hint("ui_down", "Item Down")

	Global.is_playerhelp_open = true
	player_help.show()
	get_tree().paused = true

func close_playerhelp() -> void:
	show_common_ui_elements()
	if (
		Settings.show_keybindings
		&& (Global.is_joy_connected || !DisplayServer.is_touchscreen_available())
	):
		input_panel.show()
	input_panel.remove_input_hint("open_help")
	input_panel.remove_input_hint("ui_up")
	input_panel.remove_input_hint("ui_down")
	phone_button.show()
	help_button.show()
	input_panel.show_all()

	set_process_input(true)
	player_help.set_process_input(false)

	Global.is_playerhelp_open = false
	player_help.hide()
	if reopen_backpack:
		reopen_backpack = false
		open_backpack()
	if reopen_phone:
		reopen_phone = false
		open_phone()


func open_backpack() -> void:
	if Global.is_hiding or Global.is_phone_open:
		return
	hide_common_ui_elements()
	if Global.is_joy_connected || !DisplayServer.is_touchscreen_available():
		input_panel.hide()
	input_panel.hide_all()
	phone_button.hide()
	input_panel.change_action_label("open_backpack", "Close backpack")
	input_panel.add_input_hint("ui_up", "Item Up")
	input_panel.add_input_hint("ui_down", "Item Down")
	input_panel.add_input_hint("ui_right", "Item Right")
	input_panel.add_input_hint("ui_left", "Item Left")
	input_panel.add_input_hint("ui_accept", "Select Item")
	_update_hotbar()
	backpack.hotbar_active = false
	Global.player.backpack.active_slot_index = 0
	is_backpack_open = true
	backpack.set_process_input(true)
	backpack_overlay.show()
	Global.storage_updated.emit()


func hide_common_ui_elements() -> void:
	hp_bar.hide()
	endurance_status.hide()
	item_name_display.hide()
	if !Global.is_joy_connected && DisplayServer.is_touchscreen_available():
		active_virtual_joystick.hide()
		active_button_container.hide()
	hotbar.hide()
	text_overlay.pause()
	active_item_hud.hide()
	Global.items_enabled = false
	Global.player_controls_enabled = false


func show_common_ui_elements() -> void:
	hp_bar.show()
	endurance_status.show()
	hotbar.show()
	item_name_display.show()
	text_overlay.unpause()
	active_item_hud.show()
	Global.items_enabled = true
	Global.player_controls_enabled = true
	if !Global.is_joy_connected && DisplayServer.is_touchscreen_available():
		active_virtual_joystick.show()
		active_button_container.show()


func close_backpack() -> void:
	show_common_ui_elements()
	is_backpack_open = false
	backpack.set_process_input(false)
	backpack_overlay.hide()
	if (
		Settings.show_keybindings
		&& (Global.is_joy_connected || !DisplayServer.is_touchscreen_available())
	):
		input_panel.show()
	input_panel.change_action_label("open_backpack", "Open backpack")
	input_panel.remove_input_hint("ui_up")
	input_panel.remove_input_hint("ui_down")
	input_panel.remove_input_hint("ui_right")
	input_panel.remove_input_hint("ui_left")
	input_panel.remove_input_hint("ui_accept")
	phone_button.show()
	input_panel.show_all()
	_update_hotbar()


func open_phone() -> void:
	if Global.is_hiding or is_backpack_open:
		return
	phone_button.texture_normal = phone_open_toggled
	if is_backpack_open:
		close_backpack()
	Global.is_phone_open = true
	phone.show()
	#phone.animations.play("open")
	hide_common_ui_elements()
	input_panel.hide_all()
	input_panel.add_input_hint("ui_up", "Up")
	input_panel.add_input_hint("ui_down", "Down")
	input_panel.add_input_hint("ui_left", "Left")
	input_panel.add_input_hint("ui_right", "Right")
	input_panel.add_input_hint("ui_accept", "Confirm")
	input_panel.add_input_hint("ui_cancel", "Back")


func close_phone() -> void:
	phone_button.texture_normal = phone_open
	Global.is_phone_open = false
	#phone.animations.play("close")
	phone.hide()
	show_common_ui_elements()
	input_panel.remove_input_hint("ui_up")
	input_panel.remove_input_hint("ui_down")
	input_panel.remove_input_hint("ui_left")
	input_panel.remove_input_hint("ui_right")
	input_panel.remove_input_hint("ui_accept")
	input_panel.remove_input_hint("ui_cancel")
	input_panel.show_all()


func _on_backpack_button_on_action() -> void:
	open_backpack()


func _on_backpack_closed() -> void:
	close_backpack()


func hide_phone() -> void:
	phone.hide()


func _on_open_phone_released() -> void:
	if phone_animation_finished:
		if !Global.is_phone_open:
			open_phone()
		else:
			close_phone()


func _on_joy_connection_changed(_device: int, _connected: bool) -> void:
	if (
		active_virtual_joystick.check_connected_devices()
		or not DisplayServer.is_touchscreen_available()
	):
		active_button_container.hide()
		active_virtual_joystick.hide()
		phone_button.hide()
		active_virtual_joystick.set_process_input(false)
		if Settings.show_keybindings:
			input_panel.show()
	else:
		active_button_container.show()
		active_virtual_joystick.show()
		phone_button.show()
		active_virtual_joystick.set_process_input(true)
		input_panel.hide()


func _on_input_hint_changed() -> void:
	input_panel.visible = (
		(!DisplayServer.is_touchscreen_available() || Global.is_joy_connected)
		&& Settings.show_keybindings
	)


func _on_orientation_changed() -> void:
	if Settings.left_oriented:
		active_button_container = button_container_right
		active_button_container.visible = button_container_left.visible
		button_container_left.hide()

		active_virtual_joystick = virtual_joystick_left
		active_virtual_joystick.visible = virtual_joystick_right.visible
		active_virtual_joystick.set_process_input(virtual_joystick_right.is_processing_input())
		virtual_joystick_right.hide()
		virtual_joystick_right.set_process_input(false)

		active_button_container.use_button.texture_normal = (
			button_container_left.use_button.texture_normal
		)
		active_button_container.use_button.texture_pressed = (
			button_container_left.use_button.texture_pressed
		)
		active_button_container.run_button.texture_normal = (
			button_container_left.run_button.texture_normal
		)
		active_button_container.hide_button.texture_normal = (
			button_container_left.hide_button.texture_normal
		)
		active_button_container.run_button.texture_pressed = (
			button_container_left.run_button.texture_pressed
		)
		active_button_container.hide_button.texture_pressed = (
			button_container_left.hide_button.texture_pressed
		)

		active_button_container.use_button.visible = button_container_left.use_button.visible
		active_button_container.hide_button.visible = button_container_left.hide_button.visible
		active_button_container.run_button.visible = button_container_left.run_button.visible
		active_button_container.backpack_button.visible = (
			button_container_left.backpack_button.visible
		)
	else:
		active_button_container = button_container_left
		active_button_container.visible = button_container_right.visible
		button_container_right.hide()

		active_virtual_joystick = virtual_joystick_right
		active_virtual_joystick.visible = virtual_joystick_left.visible
		active_virtual_joystick.set_process_input(virtual_joystick_left.is_processing_input())
		virtual_joystick_left.hide()
		virtual_joystick_left.set_process_input(false)

		active_button_container.use_button.texture_normal = (
			button_container_right.use_button.texture_normal
		)
		active_button_container.use_button.texture_pressed = (
			button_container_right.use_button.texture_pressed
		)
		active_button_container.run_button.texture_normal = (
			button_container_right.run_button.texture_normal
		)
		active_button_container.hide_button.texture_normal = (
			button_container_right.hide_button.texture_normal
		)
		active_button_container.run_button.texture_pressed = (
			button_container_right.run_button.texture_pressed
		)
		active_button_container.hide_button.texture_pressed = (
			button_container_right.hide_button.texture_pressed
		)
		active_button_container.use_button.visible = button_container_right.use_button.visible
		active_button_container.hide_button.visible = button_container_right.hide_button.visible
		active_button_container.run_button.visible = button_container_right.run_button.visible
		active_button_container.backpack_button.visible = (
			button_container_right.backpack_button.visible
		)

func play_pulse_anim() -> void:
	pulse_effect.show()
	effects_player.play("pulsate")

func stop_pulse_anim() -> void:
	effects_player.stop()
	pulse_effect.hide()

func show_proximity_indicator(approching_angle: float) -> void:
	if !proximity_control.visible:
		proximity_control.show()
	proximity_control.rotation = approching_angle + PI/2

func hide_proximity_indicator() -> void:
	proximity_control.hide()


func _on_player_help_closed() -> void:
	close_playerhelp()


func _on_open_help_released() -> void:
	open_playerhelp()
