class_name OuijaBoardEffect
extends ItemEffect

var ask_scene : OuijaAsk
var is_placed : bool
var selected_question : int
var ask := preload("res://items/ouija_board/ask.tscn")
var answer := preload("res://items/ouija_board/answer.tscn")
var answer_scene: Answer= answer.instantiate()
var has_interacted := false
func on_pickup() -> void:
	has_interacted = false
	is_placed = false
	Global.hud.remove_child(answer_scene)
	answer_scene.hide()

func place(_selected_question: int) -> void:
	is_placed = true
	ItemManager.remove_item()
	item.placeable_place(Global.player.position)
	selected_question = _selected_question

func execute() -> bool:
	if not is_placed:
		ask_scene = ask.instantiate()
		ask_scene.effect = self
		Global.hud.add_child(ask_scene)
		Global.player_controls_enabled = false
	else:
		if Global.ghost_room == self.item.item_room \
		&& Global.ghost.interaction() \
		&& !has_interacted \
		&& Global.ghost.ghost_object.is_ouija:
			if answer_scene.is_placed:
				has_interacted = true
				var ouija_used: Item = Item.new(
						"Ouija",
						preload("res://items/ouija_board/assets/OijaboardUnused.png"),
						self,
						ItemManager.ItemType.USEABLE
						)
				ouija_used.set_place_texture(preload("res://items/ouija_board/assets/Oijaboard.png"))
				ouija_used.placeable_place(self.placed_item.position, false)
			answer_scene.make_visible()
			return true
	return false
