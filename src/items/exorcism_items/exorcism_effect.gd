extends "res://items/item_effect.gd"
class_name ExorcismEffect

func execute() -> bool:
	# is not ghost.state == hunting?
		# start hunt state

	if Global.player.is_ghost_in_range() and Global.ghost_room == Global.player_room and item.name == Global.ghost.ghost_object.exorcism_item:
		if Global.ghost.damage():
			Global.main_scene.load_win_scene()
		return true
	return false
	
	
