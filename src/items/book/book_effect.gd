class_name BookEffect
extends ItemEffect


func execute() -> bool:
	if Global.ghost_room == self.item.item_room \
			&& Global.ghost.interaction() \
			&& Global.ghost.ghost_object.is_writing:
		Global.sound.play_writing_sound(placed_item.global_position)
		Global.ghost_interaction.new_emf_event(placed_item.global_position)
		var book_used: Item = Item.new(
			"Ghost Book",
			preload("res://items/book/assets/icon_book_used.tres"),
			null,
			ItemManager.ItemType.PLACEABLE
		)
		book_used.set_place_texture(preload("res://items/book/assets/place_book_used.tres"))

		book_used.placeable_place(self.placed_item.position, false)
		return true
	return false
