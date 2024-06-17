class_name MainMenu
extends CanvasLayer

@onready var options_menu : Control = $options
@onready var main_menu : HBoxContainer = $main

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


func _on_play_button_pressed() -> void:
	Global.main_scene.load_level()


func _on_option_button_pressed() -> void:
	main_menu.hide()
	options_menu.show()


func _on_back_to_main_pressed() -> void:
	options_menu.hide()
	main_menu.show()
