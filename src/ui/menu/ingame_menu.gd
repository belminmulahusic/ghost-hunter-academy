extends MarginContainer

signal game_paused(paused: bool)

@onready var menu_container: VBoxContainer = %MenuContainer
@onready var menu_btn: TextureButton = %MenuBtn


func _input(event: InputEvent) -> void:
	if event.is_action_pressed("ui_menu"):
		menu_btn.emit_signal("toggled", !menu_container.visible)


func _on_menu_btn_toggled(toggled_on: bool) -> void:
	if toggled_on && !menu_container.visible:
		menu_container.show()
		menu_btn.grab_focus()
		get_tree().paused = true
		game_paused.emit(true)
	else:
		menu_container.hide()
		menu_btn.release_focus()
		game_paused.emit(false)
		get_tree().paused = false


func _on_restart_btn_pressed() -> void:
	menu_btn.emit_signal("toggled", false)
	Global.main_scene.load_level()


func _on_settings_btn_pressed() -> void:
	pass  # Replace with function body.


func _on_quit_btn_pressed() -> void:
	get_tree().quit(0)
