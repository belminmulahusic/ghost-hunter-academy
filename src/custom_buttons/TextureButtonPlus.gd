class_name TextureButtonPlus
extends TextureButton

# For when we grab focus (for controller) -> sound shouldnt play the first time
var play_focus_sound : bool = true

func _on_pressed() -> void:
	Global.sound.play_ui_fx(Global.sound.ui_accept_sound, Global.sound.ui_sfx_volume)


func _on_focus_entered() -> void:
	if play_focus_sound:
		Global.sound.play_ui_fx(Global.sound.ui_cursor_sound, Global.sound.ui_sfx_volume)


func _on_mouse_entered() -> void:
	if self.focus_mode:
		self.grab_focus()
