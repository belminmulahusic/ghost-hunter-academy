class_name GameOverScreen
extends Control

var is_game_won := false

@onready var won: TextureRect = $MarginContainer/VBoxContainer/WonText
@onready var lost: TextureRect = $MarginContainer/VBoxContainer/LostText


func _ready() -> void:
	if is_game_won:
		won.show()
	else:
		lost.show()


func _on_play_again_pressed() -> void:
	Global.main_scene.load_level()


func _on_main_menu_pressed() -> void:
	pass  # Replace with function body.
