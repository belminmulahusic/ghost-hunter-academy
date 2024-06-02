extends ItemEffect
class_name OuijaBoardAsk

static var ask := preload("res://items/ouija_board/ask.tscn")
static var ask_scene := ask.instantiate()

func reset_ouija() -> void:
	var ouija_board: Item = Item.new("OuijaBoard", preload("res://items/ouija_board/assets/OijaboardUnused.png"), OuijaBoardAsk.new(), ItemManager.ItemType.USEABLE)
	ItemManager.inventory[ItemManager.active_slot_index] = null
	ItemManager.add_item_to_slot(ouija_board, ItemManager.active_slot_index)
	

func execute() -> bool:
	# ToDo Frage stellen	
	Global.hud.add_child(ask_scene)
	
	
	
	#Global.hud.remove_child(ask_scene)
	var ouija_board: Item = Item.new("Ouijaboard", preload("res://items/ouija_board/assets/Oijaboard.png"), OuijaBoardPlace.new(), ItemManager.ItemType.PLACEABLE)
	ouija_board.add_on_pickup(reset_ouija)
	ouija_board.set_place_texture(preload("res://items/ouija_board/assets/Oijaboard.png"))
	ItemManager.inventory[ItemManager.active_slot_index] = null
	ItemManager.add_item_to_slot(ouija_board, ItemManager.active_slot_index)
	return false
