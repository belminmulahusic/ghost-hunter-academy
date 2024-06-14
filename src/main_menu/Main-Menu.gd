class_name MainMenu
extends Node2D


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


func _on_play_button_on_action() -> void:
	var loading_screen : PackedScene = load("res://loading_screen/loading_screen.tscn")
	get_tree().change_scene_to_packed(loading_screen)
