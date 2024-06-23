class_name HSliderPlus
extends HSlider

# For when we grab focus (for controller) -> sound shouldnt play the first time
var play_focus_sound : bool = true

func _on_focus_entered() -> void:
	if play_focus_sound:
		Global.sound.play_ui_cursor_sound()

func _on_mouse_entered() -> void:
	if self.focus_mode:
		self.grab_focus()

