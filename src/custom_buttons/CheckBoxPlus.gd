class_name CheckBoxPlus
extends CheckBox

# For when we grab focus (for controller) -> sound shouldnt play the first time
var play_focus_sound : bool = true


func _on_focus_entered() -> void:
	if play_focus_sound:
		Global.sound.play_ui_cursor_sound()


func _on_toggled(toggled_on: bool) -> void:
	if toggled_on:
		Global.sound.play_toggle_on_sound()
	else:
		Global.sound.play_toggle_off_sound()

func _on_mouse_entered() -> void:
	if self.focus_mode:
		self.grab_focus()
