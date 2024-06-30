class_name BookEffect
extends ItemEffect

var used_texture: Texture = preload("res://items/book/assets/icon_book_used.tres")

func execute() -> bool:
	if Global.ghost_room == self.item.item_room \
			&& Global.ghost.interaction() \
			&& Global.ghost.ghost_object.is_writing:
		Global.sound.play_fx_2d(item.audio, placed_item.global_position, Global.sound.writing_volume)
		Global.ghost_interaction.new_emf_event(placed_item.global_position, 25)
		var book_used: Item = Item.new(
			item.id,
			item.name,
			used_texture,
			item.ItemType.PLACEABLE,
			null,
			used_texture
		)
		book_used.placeable_place(self.placed_item.position, false)
		return true
	return false
