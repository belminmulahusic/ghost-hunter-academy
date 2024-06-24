class_name HealingSalve
extends ItemEffect

var effect_scene: Heal = preload("res://items/healing/heal.tscn").instantiate()

func execute() -> bool:
	if(Global.player.heal(1)):
		Global.sound.play_fx(item.audio, Global.sound.heal_volume)
		effect_scene.particles.emitting = true
		Global.hud.add_child(effect_scene)
		return true
	return false
