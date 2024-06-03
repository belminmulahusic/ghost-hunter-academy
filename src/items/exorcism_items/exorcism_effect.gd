class_name ExorcismEffect
extends ItemEffect


func execute() -> bool:
	if Global.ghost.state == Global.ghost.State.ROAMING:
		Global.ghost.start_hunt()

	if (
		Global.player.is_ghost_in_range()
		and Global.ghost_room == Global.player_room
		and item.name == Global.ghost.ghost_object.exorcism_item
	):
		if Global.ghost.damage():
			Global.main_scene.load_win_scene()
		return true
	return false
