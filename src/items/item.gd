class_name Item

## The type of item decides how the item can be used. USEABLES have an active effect,
## that can be executed. PLACEABLES can be placed inside the world. UIONLY items
## don't have an effect, instead they have some sort of ui element, that gets displayed,
## when the item is selected.
enum ItemType { USEABLE, PLACEABLE, UIONLY }

var id: int
var name: String
var texture: Texture  # displayed in hotbar
var ui_scene: Control  # ui element, displayed when selecting the item; can be null
var effect: ItemEffect  # effect executed when using item button; can be null
var type: ItemType  # UIONLY, Place or Use Item
var place_item_texture: Texture  # displayed when placed; can be null
var item_room: Room
var max_cooldown: int
var place_item_scene := preload("res://items/place_item.tscn")
var is_consumable: bool
var audio: AudioStream
var description: String

func _init(
	_id: int,
	_name: String,
	_texture: Texture,
	_type: ItemType,
	_effect: ItemEffect = null,
	_place_item_texture: Texture = null,
	_ui_scene: Control = null,
	_max_cooldown: int = 0,
	_is_consumable: bool = false,
	_description: String = ""
) -> void:
	self.id = _id
	self.name = _name
	self.texture = _texture
	self.place_item_texture = _place_item_texture
	self.effect = _effect
	self.type = _type
	self.max_cooldown = _max_cooldown
	self.ui_scene = _ui_scene
	self.is_consumable = _is_consumable
	self.audio = null
	self.description = _description
	if ui_scene and is_instance_valid(Global.item_hud):
		Global.item_hud.add_child(ui_scene)
	if effect:
		effect.item = self

## Changes the texture of the place_item component
func change_place_texture(t: Texture) -> void:
	place_item_texture = t

## Calls the item effects onPickup function
func on_pickup() -> void:
	if effect:
		effect.on_pickup()

## Called when the item is selected in the hotbar
func setup() -> void:
	if ui_scene:
		ui_scene.show()

## Called when the item button is clicked or use_item key is pressed
@warning_ignore("redundant_await")
func activate() -> void:
	if (
		type == ItemType.USEABLE
		and effect
		and (not effect is ExorcismEffect
		or not Global.player.is_on_exorcism_cooldown)
	):
		if max_cooldown > 0:
			Global.player.start_exorcism_cooldown(max_cooldown)
		if await effect.execute() and is_consumable:
			Global.player.inventory.remove_item()
			Global.save_game.emit()
	if type == ItemType.PLACEABLE:
		Global.player.inventory.remove_item()
		placeable_place(Global.player.global_position)
	if Global.ghost.ghost_aggro < Global.ghost.aggro_item_threshold:
		Global.ghost.change_aggro(Global.ghost.aggro_item_mult)

## Placing the place_item component inside the map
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

## Finds the neares free item spot inside the map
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




## Called when the item is unselected in the hotbar
func teardown() -> void:
	if ui_scene:
		ui_scene.hide()
