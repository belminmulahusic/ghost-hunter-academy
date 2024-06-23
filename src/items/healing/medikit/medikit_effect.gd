class_name MedikitEffect
extends ItemEffect
var effect_sceen := preload("res://items/healing/heal.tscn").instantiate()

func execute() -> bool:
	if(Global.player.heal(2)):
		Global.sound.play_fx(Global.sound.heal_sound, Global.sound.heal_volume)
		effect_sceen.get_children()[0].get_children()[0].emitting=true
		Global.hud.add_child(effect_sceen)
		return true
	return false
