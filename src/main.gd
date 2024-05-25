extends Node

@onready var hud: CanvasLayer = $Hud
@onready var map: Node2D = $Map


func _ready() -> void:
	Global.main_scene = self
	Global.player = $Player
	Global.ghost = $Ghost
	Global.hud = $Hud
	Global.item_container = $Items
	Global.is_flashlight_on = false
	item_loadout()
	ItemManager.inventory_updated.emit()
	load_level("map_2")
	
	
func unload_level() -> void:
	if (is_instance_valid(Global.current_level)):
		Global.current_level.queue_free()
	Global.current_level = null
	
func load_level(level_name: String) -> void:
	unload_level()
	var path := "res://level/map/%s.tscn" % level_name
	if !Global.current_scene || Global.current_scene.resource_path != path:
		Global.current_scene = ResourceLoader.load(path)
	if (Global.current_scene):
		Global.current_level = Global.current_scene.instantiate()
		map.add_child(Global.current_level)
				
func item_loadout() -> void:
	
	## EMF
	var emf: Item = Item.new("EMF", preload("res://items/emf_reader/assets/EMF_32px.png"), null, ItemManager.ItemType.UIONLY)
	emf.set_ui_scene(preload("res://items/emf_reader/emf_reader_ui.tscn"))
	ItemManager.add_item_to_slot(emf, 0)
	
	# Flashlight
	# Die Textur ist oversized, falls jemand nen Fix findet bitte hier auch xd
	var flashlight_texture : Texture = preload("res://items/flashlight/assets/flashlight_32.png")
	var flashlight : Item = Item.new("Flashlight", flashlight_texture, LightEffect.new(), ItemManager.ItemType.USEABLE)
	ItemManager.add_item_to_slot(flashlight, 1)
	
	# Book
	var book: Item = Item.new("Buch", preload("res://items/book/assets/icon_book.tres"), BookEffect.new(), ItemManager.ItemType.PLACEABLE)
	book.set_place_texture(preload("res://items/book/assets/place_book.tres"))
	ItemManager.add_item_to_slot(book, 2)
	
	# Thermometer
	var thermometer: Item = Item.new("Thermometer", preload("res://items/thermometer/assets/thermometer_32.png"), null, ItemManager.ItemType.UIONLY)
	thermometer.set_ui_scene(preload("res://items/thermometer/thermometer.tscn"))
	# ItemManager.add_item_to_slot(thermometer, 3)
	
	# Exorcism Items
	var holy_water: Item = Item.new("Weihwasser", preload("res://items/exorcism_items/assets/holy_water_32.png"), ExorcismEffect.new(), ItemManager.ItemType.USEABLE)
	var holy_cross: Item = Item.new("Heiliges Kreuz", preload("res://items/exorcism_items/assets/holy_cross_32.png"), ExorcismEffect.new(), ItemManager.ItemType.USEABLE)
	var silver_bullet: Item = Item.new("Silber Kugel", preload("res://items/exorcism_items/assets/silver_bullet_32.png"), ExorcismEffect.new(), ItemManager.ItemType.USEABLE)
	ItemManager.add_item_to_slot(holy_water, 3)
