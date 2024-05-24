@icon("res://ui/assets/better_button.svg")
class_name BetterButton
extends TouchScreenButton

signal toggled(is_toggled: bool)

enum on_action { ON_BUTTON_RELEASE = 0, ON_BUTTON_PRESS = 1 }
const action_name := ["pressed","released"]

@export var action_mode: on_action
@export var toggle_mode: bool = false
@export var button_pressed: bool = false

func _ready() -> void:
	connect(action_name[action_mode], _on_toggle)

func _on_toggle() -> void:
	button_pressed = !button_pressed
	toggled.emit(button_pressed)
