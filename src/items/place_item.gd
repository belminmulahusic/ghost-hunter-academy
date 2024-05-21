extends Node2D
class_name PlaceItem

var item: Item # item which placed this place_item
@onready var sprite: Sprite2D = $Sprite2D
@onready var button: TextureButton = $GUI/pickup_button

var is_player_in_range := false # is player inside area2d

func _ready() -> void:
	ItemManager.inventory_button_updated.connect(_on_button_updated)

func _process(_delta: float) -> void:
	if is_player_in_range and ItemManager.is_slot_free() and Input.is_action_just_pressed("add_item"):
		var test := Global.item_container.get_children()
		pickup()

# add item to hotbar and remove it from the map
func pickup() -> void:
	if item:
		ItemManager.add_item(item)
	self.queue_free()

func set_item(original: Item) -> void:
	item = original
	if item.place_item_texture:
		sprite.texture = item.place_item_texture
	else:
		sprite.texture = item.texture

func _on_area_2d_body_entered(body: Node2D) -> void:
	if body.is_in_group("Player"):
		if ItemManager.is_slot_free():
			button.show()
		is_player_in_range = true

func _on_area_2d_body_exited(body: Node2D) -> void:
	if body.is_in_group("Player"):
		button.hide()
		is_player_in_range = false

func _on_button_updated() -> void:
	if is_player_in_range and ItemManager.is_slot_free():
		button.show()
	else:
		button.hide()


func _on_pickup_button_pressed() -> void:
	if is_player_in_range and ItemManager.is_slot_free():
		pickup()


func _on_book_interaction_cooldown_timeout() -> void:
	if item.effect:
		if item.effect.execute():
			
			self.visible = false
			Global.item_container.remove_child(self)
			self.queue_free()
