class_name ExorcismEffect
extends ItemEffect

#@onready var anim_player: AnimationPlayer = $exorcism_effects/AnimationPlayer
#func _ready() -> void:
	#var exorcism_effect_scene :PackedScene = load("res://items/exorcism_items/exorcism_effect.tscn").instantiate()

func execute() -> bool:
	Global.sound.play_exorcism_sound(item.name)
	play_execute_animation()
	if (Global.ghost.state == Global.ghost.State.ROAMING
	&& item.name != Global.ghost.ghost_object.exorcism_item):
		Global.ghost.start_hunt()

	if can_ghost_be_damaged():
		Global.ghost.show()
		await Global.ghost.start_damage_anim()
		Global.ghost.hide()
		if Global.ghost.damage():
			Global.main_scene.load_end_screen(true)
		if item.name != Global.ghost.ghost_object.exorcism_item:
			Global.ghost.stop_hunt()
		return true
	return false

func can_ghost_be_damaged() -> bool:
	return (
		Global.player.is_ghost_in_range()
		and Global.ghost_room == Global.player_room
		and item.name == Global.ghost.ghost_object.exorcism_item
	)

func play_execute_animation() -> void:
	if item.name == "Holy Cross":
		Global.player.exorcism_effects.scale = Vector2 (2.3, 2.3)
	elif item.name == "Holy Water" || item.name == "Magic Hand Mirror":
		Global.player.exorcism_effects.scale = Vector2 (2, 2)
	else:
		Global.player.exorcism_effects.scale = Vector2 (1.7, 1.7)
	Global.player.exorcism_effects.show()
	Global.player.exorcism_effects.play(item.name)
	await Global.player.exorcism_effects.animation_finished
	Global.player.exorcism_effects.hide()
