class_name Item

var name: String
var texture: Texture # displayed in hotbar
var ui_scene: Control # ui element, displayed when selecting the item; can be null
var effect: ItemEffect # effect executed when using item button; can be null
var type: ItemManager.ItemType # UIONLY, Place or Use Item
var place_item_texture: Texture # displayed when placed; can be null
var item_room: Room
var cooldown_time : SceneTreeTimer
var max_cooldown : int

var place_item_scene := preload("res://items/place_item.tscn")

func _init(n: String, t: Texture, e: ItemEffect, it: ItemManager.ItemType, cd: int = 0) -> void:
	name = n
	texture = t
	effect = e
	type = it
	max_cooldown = cd
	if effect:
		effect.item = self


func set_place_texture(t: Texture) -> void:
	place_item_texture = t

func set_ui_scene(ui: PackedScene) -> void:
	if ui:
		ui_scene = ui.instantiate()

# called when the item is selected in hotbar
func setup() -> void:
	if ui_scene && is_instance_valid(Global.item_hud):
		Global.item_hud.add_child(ui_scene)

# called when the item button is clicked
func activate() -> void:
	if type == ItemManager.ItemType.USEABLE and effect and (not cooldown_time or cooldown_time.time_left <= 0):
		if max_cooldown > 0:
			start_cooldown()
		var _result := effect.execute()
	if type == ItemManager.ItemType.PLACEABLE:
		ItemManager.remove_item()
		placeable_place(Global.player.position)


func placeable_place(position: Vector2) -> void:
	var place_item: PlaceItem = place_item_scene.instantiate() as PlaceItem
	place_item.position = position
	Global.item_container.add_child(place_item)
	place_item.set_item(self)
	item_room = Global.player_room
	if effect:
		effect.placed_item = place_item

func start_cooldown() -> void:
	cooldown_time = Global.current_scene.get_tree().create_timer(max_cooldown)

# called when the item is unselected in hotbar
func teardown() -> void:
	if ui_scene && is_instance_valid(Global.item_hud):
		Global.item_hud.remove_child(ui_scene)
