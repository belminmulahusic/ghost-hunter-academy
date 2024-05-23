class_name VirtualJoystick

extends Control


## Based on: https://github.com/MarcoFazioRandom/Virtual-Joystick-Godot

@export var pressed_color := Color.GRAY
@export_range(0, 200, 1) var deadzone_size : float = 10
@export_range(0, 500, 1) var clampzone_size : float = 95
@export_range(0, 500, 1) var walk_clamp : float = 75

@export var action_left := "move_left"
@export var action_right := "move_right"
@export var action_up := "move_up"
@export var action_down := "move_down"
@export var action_run := "move_run"


var is_pressed := false
var output := Vector2.ZERO
var _touch_index : int = -1

@onready var _base := $RunRing as Control
@onready var _tip := $Tip as Control
	
@onready var _base_default_position : Vector2 = _base.position
@onready var _tip_default_position : Vector2 = _tip.position

@onready var _default_color : Color = _tip.modulate

# FUNCTIONS

# joypad detection
func check_connected_devices() -> bool:
	var joy_connected: bool = false
	for joy in Input.get_connected_joypads():
		if Input.is_joy_known(joy):
			return true
	return false

func _on_joy_connection_changed(device: int, connected: bool) -> void:
	if !connected && !Input.is_joy_known(device):
		show()
		set_process_input(true)
	if check_connected_devices():
		hide()
		set_process_input(false)

func _init() -> void:
	Input.connect("joy_connection_changed", _on_joy_connection_changed)

func _ready() -> void:
	if not DisplayServer.is_touchscreen_available():
		hide()
		set_process_input(false)
	if check_connected_devices():
		hide()
		set_process_input(false)


func _input(event: InputEvent) -> void:
	if event is InputEventScreenTouch:		
		var touch_event := event as InputEventScreenTouch
		if touch_event.pressed:
			if is_point_inside_joystick_area(touch_event.position) and _touch_index == -1:
				_touch_index = touch_event.index
				_tip.modulate = pressed_color
				_update_joystick(touch_event.position)
				get_viewport().set_input_as_handled()
		elif touch_event.index == _touch_index:
			_reset()
			get_viewport().set_input_as_handled()
	elif event is InputEventScreenDrag:
		var touch_event := event as InputEventScreenDrag
		if touch_event.index == _touch_index:
			_update_joystick(touch_event.position)
			get_viewport().set_input_as_handled()

func _move_tip(new_position: Vector2) -> void:
	_tip.global_position = new_position - _tip.pivot_offset * _base.get_global_transform_with_canvas().get_scale()

func is_point_inside_joystick_area(point: Vector2) -> bool:
	var x: bool = point.x >= global_position.x and point.x <= global_position.x + (size.x * get_global_transform_with_canvas().get_scale().x)
	var y: bool = point.y >= global_position.y and point.y <= global_position.y + (size.y * get_global_transform_with_canvas().get_scale().y)
	return x and y

func get_base_radius() -> Vector2:
	return _base.size * _base.get_global_transform_with_canvas().get_scale() / 2

func _update_joystick(touch_position: Vector2) -> void:
	var base_radius := get_base_radius()
	var center : Vector2 = _base.global_position + base_radius
	var vector : Vector2 = touch_position - center
	vector = vector.limit_length(clampzone_size)
	var move_vector: Vector2 = vector.limit_length(walk_clamp)
	_move_tip(center + vector)
	
	if move_vector.length_squared() > deadzone_size * deadzone_size:
		is_pressed = true
		output = (move_vector - (move_vector.normalized() * deadzone_size)) / (walk_clamp - deadzone_size)
	else:
		is_pressed = false
		output = Vector2.ZERO
	
	#if should run
	if output.length() >= 0.99:
		var event: InputEventAction = InputEventAction.new()
		event.action = action_run
		event.pressed = true
		Input.parse_input_event(event)
		Input.action_press(action_run)
	else:
		var event: InputEventAction = InputEventAction.new()
		event.action = action_run
		event.pressed = false
		Input.parse_input_event(event)
		Input.action_release(action_run)
		
	if output.x > 0:
		Input.action_release(action_left)
		Input.action_press(action_right, output.x)
		
	else:
		Input.action_release(action_right)
		Input.action_press(action_left, -output.x)

	if output.y > 0:
		Input.action_release(action_up)
		Input.action_press(action_down, output.y)
	else:
		Input.action_release(action_down)
		Input.action_press(action_up, -output.y)

func _reset() -> void:
	is_pressed = false
	output = Vector2.ZERO
	_touch_index = -1
	_tip.modulate = _default_color
	_base.position = _base_default_position
	_tip.position = _tip_default_position
	
	for action: String in [action_left, action_right, action_down, action_up]:
		Input.action_release(action)
