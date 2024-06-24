class_name LightEffect
extends ItemEffect


# Called when the node enters the scene tree for the first time.
func execute() -> bool:
	Global.sound.play_fx(item.audio, Global.sound.flashlight_volume)
	if Global.is_flashlight_on:
		Global.is_flashlight_on = false
	else:
		Global.is_flashlight_on = true
	return false
