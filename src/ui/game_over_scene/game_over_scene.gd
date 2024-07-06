class_name GameOverScreen
extends Control

var is_game_won := false

@onready var won: TextureRect = $MarginContainer/VBoxContainer/WonText
@onready var lost: TextureRect = $MarginContainer/VBoxContainer/LostText
@onready var play_again: TextureButtonPlus = $MarginContainer/VBoxContainer/VBoxContainer/PlayAgain


func _ready() -> void:
	Global.input_device_changed.connect(_on_input_device_changed)
	if is_game_won:
		won.show()
	else:
		lost.show()
	_on_input_device_changed(Global.active_input)


func _on_input_device_changed(new_input: Global.InputMode) -> void:
	if new_input == Global.InputMode.TOUCH:
		for button : Control in get_tree().get_nodes_in_group("UI_buttons"):
			button.set_focus_mode(button.FOCUS_NONE)
	else:
		for button : Control in get_tree().get_nodes_in_group("UI_buttons"):
			button.set_focus_mode(button.FOCUS_ALL)
		play_again.play_focus_sound = false
		play_again.grab_focus()
		play_again.play_focus_sound = true

func _on_play_again_pressed() -> void:
	Global.main_scene.load_level()


func _on_main_menu_pressed() -> void:
	Global.main_scene.load_main_menu()
