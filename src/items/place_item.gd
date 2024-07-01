class_name PlaceItem
extends Node2D

var item: Item  # item which placed this place_item
var is_player_in_range := false  # is player inside area2d

@onready var sprite: Sprite2D = $Sprite2D

## Adds item to hotbar and removes it from the map
func pickup() -> bool:
	if is_player_in_range and Global.player.inventory.is_slot_free():
		if item:
			item.on_pickup()
			Global.player.inventory.add_item(item)
		self.queue_free()
		return true
	return false

## Adds the item instance that is placing this place_item
func set_item(original: Item) -> void:
	item = original
	if item.place_item_texture:
		sprite.texture = item.place_item_texture
	else:
		sprite.texture = item.texture


func _on_area_2d_body_entered(body: Node2D) -> void:
	if body.is_in_group("Player"):
		Global.player_could_pickup.emit(true, self)
		is_player_in_range = true


func _on_area_2d_body_exited(body: Node2D) -> void:
	if body.is_in_group("Player"):
		Global.player_could_pickup.emit(false, self)
		is_player_in_range = false


func _on_interaction_cooldown_timeout() -> void:
	if item.effect && item.effect.execute():
		self.visible = false
		Global.item_container.remove_child(self)
		self.queue_free()
