class_name HealingSalve
extends ItemEffect


func execute() -> bool:
	if(Global.player.heal(1)):
		Global.sound.play_fx(Global.sound.heal_sound, Global.sound.heal_volume)
		Global.player.heal_particle.emitting = true
		return true
	return false
