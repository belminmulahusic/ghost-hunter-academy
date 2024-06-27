class_name OuijaBoardEffect
extends ItemEffect

var ask_scene : OuijaAsk
var is_placed : bool
var selected_question : int
var ask := preload("res://items/ouija_board/ask.tscn")
var answer := preload("res://items/ouija_board/answer.tscn")
var ouija := preload("res://items/ouija_board/assets/Oijaboard.png")
var answer_scene: Answer= answer.instantiate()
var has_interacted := false
var ouija_position: Vector2
func on_pickup() -> void:
	item.change_place_texture(preload("res://items/ouija_board/assets/OijaboardUnused.png"))
	has_interacted = false
	is_placed = false
	Global.hud.remove_child(answer_scene)
	answer_scene.hide()
	ouija_position = Vector2(0,0)

func place(_selected_question: int) -> void:
	is_placed = true
	Global.player.inventory.remove_item()
	Global.inventory_updated.emit()
	ouija_position = Global.player.position
	item.placeable_place(ouija_position)
	selected_question = _selected_question

func execute() -> bool:
	if not is_placed:
		Global.hide_ui.emit(true)
		ask_scene = ask.instantiate()
		ask_scene.effect = self
		Global.hud.add_child(ask_scene)
		Global.player_controls_enabled = false
		ask_scene.ask1.grab_focus()
	else:
		if Global.ghost_room == self.item.item_room \
		&& Global.ghost.interaction() \
		&& !has_interacted \
		&& Global.ghost.ghost_object.is_ouija:
			Global.ghost_interaction.new_emf_event(ouija_position, 15)
			if answer_scene.is_placed:
				has_interacted = true
				var ouija_used: Item = Item.new(
						item.id,
						item.name,
						ouija,
						item.ItemType.USEABLE,
						self,
						item.place_item_texture
						)
				ouija_used.placeable_place(self.placed_item.position, false)
				if Global.ghost.ghost_aggro + ask_scene.questions[ask_scene.active].increas_aggro < 100:
					Global.ghost.ghost_aggro += ask_scene.questions[ask_scene.active].increas_aggro
				else:
					Global.ghost.ghost_aggro = 100
			answer_scene.make_visible()
			return true
	return false
