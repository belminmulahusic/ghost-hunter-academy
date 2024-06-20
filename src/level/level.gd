extends Node2D

var ouija_texture: Texture
@onready var map: Node2D = $Map

func _ready() -> void:
	ouija_texture = preload("res://items/ouija_board/assets/OijaboardUnused.png")
	Global.player = $Player
	Global.ghost = $Ghost
	Global.hud = $Hud
	Global.item_container = $Items
	Global.is_flashlight_on = false
	Global.player_controls_enabled = true
	Global.is_hiding = false
	Global.is_phone_open = false
	item_loadout()
	ItemManager.inventory_updated.emit()
	load_level()
	OuijaAsk.set_questions()


func load_level() -> void:
	var path := "res://level/map/map_2.tscn"  # later a random map can here be chosen instead
	var scene: PackedScene = load(path)
	if scene:
		Global.current_level = scene.instantiate()
		map.add_child(Global.current_level)



func item_loadout() -> void:
	## Medikit
	var _medikit: Item = Item.new(
		"Medikit",
		preload("res://items/healing/medikit/assets/medikit_32x32.png"),
		MedikitEffect.new(),
		ItemManager.ItemType.USEABLE
	)
	_medikit.is_consumable = true
	ItemManager.add_item_to_backpack(_medikit)
	
	## EMF
	var _emf: Item = Item.new(
		"EMF",
		preload("res://items/emf_reader/assets/EMF_32px.png"),
		null,
		ItemManager.ItemType.UIONLY
	)
	_emf.set_ui_scene(preload("res://items/emf_reader/emf_reader_ui.tscn"))
	ItemManager.add_item_to_slot(_emf, 0)

	# Flashlight
	# Die Textur ist oversized, falls jemand nen Fix findet bitte hier auch xd
	var _flashlight: Item = Item.new(
		"Flashlight",
		preload("res://items/flashlight/assets/flashlight_32.png"),
		LightEffect.new(),
		ItemManager.ItemType.USEABLE
	)
	ItemManager.add_item_to_slot(_flashlight, 1)

	# Book
	var BookTexture := preload("res://items/book/assets/icon_book.tres")
	var BookTextureUsed := preload("res://items/book/assets/place_book.tres")
	var _book: Item = Item.new(
		"Ghost Book",
		BookTexture,
		BookEffect.new(),
		ItemManager.ItemType.PLACEABLE
	)
	_book.set_place_texture(BookTextureUsed)
	ItemManager.add_item_to_backpack(_book)
	# Ouijaboard
	var _ouija: Item = Item.new(
		"Ouijaboard",
		ouija_texture,
		OuijaBoardEffect.new(),
		ItemManager.ItemType.USEABLE
	)
	_ouija.set_place_texture(ouija_texture) 
	ItemManager.add_item_to_backpack(_ouija)

	var _book2: Item = Item.new(
		"Ghost Book",
		BookTexture,
		BookEffect.new(),
		ItemManager.ItemType.PLACEABLE
	)
	_book2.set_place_texture(BookTextureUsed)
	ItemManager.add_item_to_backpack(_book2)

	# Thermometer
	var _thermometer: Item = Item.new(
		"Thermometer",
		preload("res://items/thermometer/assets/thermometer_32.png"),
		null,
		ItemManager.ItemType.UIONLY
	)
	_thermometer.set_ui_scene(preload("res://items/thermometer/thermometer.tscn"))
	ItemManager.add_item_to_backpack(_thermometer)

	# Exorcism Items
	var _holy_water: Item = Item.new(
		"Holy Water",
		preload("res://items/exorcism_items/assets/holy_water_32.png"),
		ExorcismEffect.new(),
		ItemManager.ItemType.USEABLE,
		20
	)
	ItemManager.add_item_to_backpack(_holy_water)
	var _holy_cross: Item = Item.new(
		"Holy Cross",
		preload("res://items/exorcism_items/assets/holy_cross_32.png"),
		ExorcismEffect.new(),
		ItemManager.ItemType.USEABLE,
		20
	)
	ItemManager.add_item_to_backpack(_holy_cross)
	var _silver_bullet: Item = Item.new(
		"Silver Bullet",
		preload("res://items/exorcism_items/assets/silver_bullet_32.png"),
		ExorcismEffect.new(),
		ItemManager.ItemType.USEABLE,
		20
	)
	ItemManager.add_item_to_backpack(_silver_bullet)
	var _talisman: Item = Item.new(
		"Talisman",
		preload("res://items/exorcism_items/assets/talisman_32.png"),
		ExorcismEffect.new(),
		ItemManager.ItemType.USEABLE,
		20
	)
	ItemManager.add_item_to_backpack(_talisman)
	var _mirror: Item = Item.new(
		"Magic Hand Mirror",
		preload("res://items/exorcism_items/assets/mirror_32.png"),
		ExorcismEffect.new(),
		ItemManager.ItemType.USEABLE,
		20
	)
	ItemManager.add_item_to_backpack(_mirror)
