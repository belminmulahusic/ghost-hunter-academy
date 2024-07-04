extends Node


func _ready() -> void:
	if Input.get_connected_joypads().any(
		func(device: int) -> void: return Input.is_joy_known(device)
	):
		Global.active_input = Global.InputMode.CONTROLLER
	elif DisplayServer.is_touchscreen_available():
		Global.active_input = Global.InputMode.TOUCH
	else:
		Global.active_input = Global.InputMode.KEYBOARD


func _input(event: InputEvent) -> void:
	if (
		event is InputEventJoypadButton
		or (event is InputEventJoypadMotion and absf((event as InputEventJoypadMotion).axis_value) > 0.5)
	):
		_change_touch_status(Global.InputMode.CONTROLLER)
	elif event is InputEventScreenTouch:
		_change_touch_status(Global.InputMode.TOUCH)
	elif event is InputEventKey:
		_change_touch_status(Global.InputMode.KEYBOARD)


func _change_touch_status(new_input: Global.InputMode) -> void:
	if Global.active_input != new_input:
		Global.active_input = new_input
		Global.input_device_changed.emit(new_input)
