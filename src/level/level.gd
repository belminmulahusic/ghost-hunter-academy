extends Node2D

@onready var map: Node2D = $Map

func _ready() -> void:
	init_global()
	item_loadout()
	Global.inventory_updated.emit()
	OuijaAsk.set_questions()

	load_level()


func init_global() -> void:
	Global.player = $Player
	Global.ghost = $Ghost
	Global.hud = $Hud
	Global.item_container = $Items
	Global.is_flashlight_on = false
	Global.player_controls_enabled = true
	Global.is_hiding = false
	Global.is_phone_open = false


func load_level() -> void:
	Global.main_scene.load_with_loadscreen("res://level/maps/mansion/mansion.tscn", map)



func item_loadout() -> void:
	## EMF
	var _emf: Item = Item.new(
		"EMF",
		preload("res://items/emf_reader/assets/EMF_32px.png"),
		null,
		Item.ItemType.UIONLY
	)
	_emf.set_ui_scene(preload("res://items/emf_reader/emf_reader_ui.tscn"))
	Global.player.inventory.add_item_to_slot(_emf, 0)

	# Flashlight
	# Die Textur ist oversized, falls jemand nen Fix findet bitte hier auch xd
	var _flashlight: Item = Item.new(
		"Flashlight",
		preload("res://items/flashlight/assets/flashlight_32.png"),
		LightEffect.new(),
		Item.ItemType.USEABLE
	)
	Global.player.inventory.add_item_to_slot(_flashlight, 1)

	# Book
	var _book: Item = Item.new(
		"Ghost Book",
		preload("res://items/book/assets/icon_book.tres"),
		BookEffect.new(),
		Item.ItemType.PLACEABLE
	)
	_book.set_place_texture(preload("res://items/book/assets/place_book.tres"))
	Global.player.backpack.add_item_to_first_free_slot(_book)
	# Ouijaboard
	var OuijaTexture: Texture = preload("res://items/ouija_board/assets/OijaboardUnused.png")
	var _ouija: Item = Item.new(
		"Ouijaboard",
		OuijaTexture,
		OuijaBoardEffect.new(),
		Item.ItemType.USEABLE
	)
	_ouija.set_place_texture(OuijaTexture)
	Global.player.backpack.add_item_to_first_free_slot(_ouija)

	# Thermometer
	var _thermometer: Item = Item.new(
		"Thermometer",
		preload("res://items/thermometer/assets/thermometer_32.png"),
		null,
		Item.ItemType.UIONLY
	)
	_thermometer.set_ui_scene(preload("res://items/thermometer/thermometer.tscn"))
	Global.player.backpack.add_item_to_first_free_slot(_thermometer)

	# Exorcism Items
	var _holy_water: Item = Item.new(
		"Holy Water",
		preload("res://items/exorcism_items/assets/holy_water_32.png"),
		ExorcismEffect.new(),
		Item.ItemType.USEABLE,
		20
	)
	Global.player.backpack.add_item_to_first_free_slot(_holy_water)
	var _holy_cross: Item = Item.new(
		"Holy Cross",
		preload("res://items/exorcism_items/assets/holy_cross_32.png"),
		ExorcismEffect.new(),
		Item.ItemType.USEABLE,
		20
	)
	Global.player.backpack.add_item_to_first_free_slot(_holy_cross)
	var _silver_bullet: Item = Item.new(
		"Silver Bullet",
		preload("res://items/exorcism_items/assets/silver_bullet_32.png"),
		ExorcismEffect.new(),
		Item.ItemType.USEABLE,
		20
	)
	Global.player.backpack.add_item_to_first_free_slot(_silver_bullet)
	var _talisman: Item = Item.new(
		"Talisman",
		preload("res://items/exorcism_items/assets/talisman_32.png"),
		ExorcismEffect.new(),
		Item.ItemType.USEABLE,
		20
	)
	Global.player.backpack.add_item_to_first_free_slot(_talisman)
	var _mirror: Item = Item.new(
		"Magic Hand Mirror",
		preload("res://items/exorcism_items/assets/mirror_32.png"),
		ExorcismEffect.new(),
		Item.ItemType.USEABLE,
		20
	)
	Global.player.backpack.add_item_to_first_free_slot(_mirror)
