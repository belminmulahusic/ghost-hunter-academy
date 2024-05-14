extends MarginContainer


signal game_paused(paused: bool)

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass

func _on_menu_btn_toggled(toggled_on: bool) -> void:
	if toggled_on && !%MenuContainer.visible:
		%MenuContainer.show()
		get_tree().paused = true
		game_paused.emit(true)
	else:
		%MenuContainer.hide()
		%MenuBtn.release_focus()
		game_paused.emit(false)
		get_tree().paused = false


func _on_restart_btn_pressed() -> void:
	%MenuBtn.emit_signal("toggled", false)
	get_tree().reload_current_scene()

func _on_settings_btn_pressed() -> void:
	pass # Replace with function body.


func _on_quit_btn_pressed() -> void:
	get_tree().quit(0)
