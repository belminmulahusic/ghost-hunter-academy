extends ItemEffect
class_name BookEffect


func execute() -> bool:
	if Global.ghost_room == self.item.item_room && Global.ghost.interaction(true):
		var book_used: Item = Item.new("Buch", preload("res://items/book/assets/icon_book_used.tres"), null, ItemManager.ItemType.PLACEABLE)
		book_used.set_place_texture(preload("res://items/book/assets/place_book_used.tres"))
		
		var placed_book := book_used.placeable_place(self.placed_item.position)
		placed_book.is_player_in_range = self.placed_item.is_player_in_range
		ItemManager.inventory_button_updated.emit()
		
		return true
	return false
