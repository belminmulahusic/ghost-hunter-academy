class_name ExorcismEffect
extends ItemEffect


func execute() -> bool:
	if (Global.ghost.state == Global.ghost.State.ROAMING
	&& item.id != Global.ghost.ghost_object.exorcism_item):
		Global.ghost.start_hunt()

	if can_ghost_be_damaged():
		Global.ghost.show()
		await Global.ghost.start_damage_anim()
		Global.ghost.hide()
		if Global.ghost.damage():
			Global.level_ended.emit(true)
			Global.main_scene.load_end_screen(true)
		if item.id != Global.ghost.ghost_object.exorcism_item:
			Global.ghost.stop_hunt()
		return true
	return false

func can_ghost_be_damaged() -> bool:
	return (
		Global.player.is_ghost_in_range()
		and Global.ghost_room == Global.player_room
		and item.id == Global.ghost.ghost_object.exorcism_item
	)
