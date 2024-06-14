class_name MainMenu
extends CanvasLayer


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


func _on_play_button_pressed() -> void:
	Global.main_scene.load_level()


func _on_option_button_pressed() -> void:
	pass # Replace with function body.
