class_name MedikitEffect
extends ItemEffect

func execute() -> bool:
	if(Global.player.heal(2)):
		Global.sound.play_fx(item.audio, Global.sound.heal_volume)
		Global.player.heal_particle.emitting=true
		return true
	return false
