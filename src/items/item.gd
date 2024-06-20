class_name Item

var name: String
var texture: Texture  # displayed in hotbar
var ui_scene: Control  # ui element, displayed when selecting the item; can be null
var effect: ItemEffect  # effect executed when using item button; can be null
var type: ItemManager.ItemType  # UIONLY, Place or Use Item
var place_item_texture: Texture  # displayed when placed; can be null
var item_room: Room
var max_cooldown: int
var place_item_scene := preload("res://items/place_item.tscn")
var is_consumable: bool

func _init(
	_name: String,
	_texture: Texture,
	_effect: ItemEffect,
	_type: ItemManager.ItemType,
	cooldown: int = 0
) -> void:
	self.name = _name
	self.texture = _texture
	self.effect = _effect
	self.type = _type
	self.max_cooldown = cooldown
	if self.effect:
		self.effect.item = self


func set_place_texture(t: Texture) -> void:
	place_item_texture = t

func on_pickup() -> void:
	if effect:
		effect.on_pickup()

func set_ui_scene(ui: PackedScene) -> void:
	if ui && is_instance_valid(Global.item_hud):
		ui_scene = ui.instantiate()
		ui_scene.hide()
		Global.item_hud.add_child(ui_scene)

# called when the item is selected in hotbar
func setup() -> void:
	if ui_scene:
		ui_scene.show()

# called when the item button is clicked
func activate() -> void:
	if (
		type == ItemManager.ItemType.USEABLE
		and effect
		and (not effect is ExorcismEffect
		or not ItemManager.is_on_exorcism_cooldown())
	):
		if max_cooldown > 0:
			ItemManager.start_exorcism_cooldown(max_cooldown)
		effect.execute()
		if(effect.consume()):
			ItemManager.remove_item()
	if type == ItemManager.ItemType.PLACEABLE:
		ItemManager.remove_item()
		placeable_place(Global.player.global_position)
	if Global.ghost.ghost_aggro < 25:
		Global.ghost.change_aggro(0.1)


func placeable_place(position: Vector2, adjust := true) -> void:
	var place_item: PlaceItem = place_item_scene.instantiate() as PlaceItem
	place_item.global_position = (
		adjust_position(
			position, Global.player_room.item_spots, Global.item_container.get_children()
		)
		if adjust
		else position
	)

	Global.item_container.add_child(place_item)
	place_item.set_item(self)
	item_room = Global.player_room
	if effect:
		effect.placed_item = place_item


func adjust_position(pos: Vector2, spots: Array[Node], placed_items: Array[Node]) -> Vector2:
	var closest_spot_distance := INF
	var closest_spot := Vector2.INF
	for spot: Node2D in spots:
		if (
			pos.distance_to(spot.global_position) < closest_spot_distance
			and not (
				placed_items
				. map(func(node: Node2D) -> Vector2: return node.global_position)
				. has(spot.global_position)
			)
		):
			closest_spot_distance = pos.distance_to(spot.global_position)
			closest_spot = spot.global_position
	return closest_spot




# called when the item is unselected in hotbar
func teardown() -> void:
	if ui_scene:
		ui_scene.hide()
