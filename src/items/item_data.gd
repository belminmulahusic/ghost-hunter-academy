class_name ItemData
extends Resource

@export var id: int
@export var name: String
@export var texture: Texture  # displayed in hotbar
@export var ui_scene_path: String  # ui element, displayed when selecting the item; can be null
@export var effect_path: String  # effect executed when using item button; can be null
@export var type: Item.ItemType  # UIONLY, Place or Use Item
@export var place_item_texture: Texture  # displayed when placed; can be null
@export var max_cooldown: int
@export var is_consumable: bool
@export var audio: AudioStream
@export var description: String

func _init(_id: int = 0) -> void:
	self.id = _id

func data_to_item() -> Item:
	var ui_scene: Control = null
	var item_effect: ItemEffect = null

	if ui_scene_path != "":
		var scene: PackedScene = load(ui_scene_path) as PackedScene
		if scene:
			ui_scene = scene.instantiate()
			ui_scene.hide()
	if effect_path != "":
		var effect: GDScript = load(effect_path)
		if effect:
			item_effect = effect.new()

	var item := Item.new(
		id,
		name,
		texture,
		type,
		item_effect,
		place_item_texture,
		ui_scene,
		max_cooldown,
		is_consumable,
		description
	)
	item.audio = audio
	return item
