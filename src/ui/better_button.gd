@icon("res://ui/assets/better_button.svg")
class_name BetterButton
extends TouchScreenButton

signal toggled(is_toggled: bool)
signal on_action

enum ActionType { ON_BUTTON_RELEASE = 0, ON_BUTTON_PRESS = 1 }
const ACTION_NAME: Array[String] = ["released", "pressed"]

@export var action_mode: ActionType
@export var toggle_mode: bool = false
@export var button_pressed: bool = false


func _ready() -> void:
	connect(ACTION_NAME[action_mode], _on_action)
	if toggle_mode && action_mode == ActionType.ON_BUTTON_PRESS:
		connect(ACTION_NAME[0], _after_toggle)


func _on_toggle() -> void:
	button_pressed = !button_pressed
	toggled.emit(button_pressed)


func _after_toggle() -> void:
	var tmp := texture_normal
	texture_normal = texture_pressed
	texture_pressed = tmp


func _on_action() -> void:
	on_action.emit()
	if toggle_mode:
		_on_toggle()
		if action_mode == ActionType.ON_BUTTON_RELEASE:
			_after_toggle()


func emit_action() -> void:
	emit_signal(action_name[action_mode])
	if toggle_mode && action_mode == action_type.ON_BUTTON_PRESS:
		emit_signal(action_name[0])
