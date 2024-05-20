extends Node

@onready var hud: CanvasLayer = $Hud
@onready var map: Node2D = $Map


func _ready() -> void:
	Global.main_scene = self
	Global.player = $Player
	Global.ghost = $Ghost
	Global.hud = $Hud
	Global.item_container = $Items
	ItemManager.active_slot_index = 0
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
	var resource: PackedScene = ResourceLoader.load(path)
	if (resource):
		Global.current_level = resource.instantiate()
		map.add_child(Global.current_level)
				
func item_loadout() -> void:
	## EMF
	#var emf: Item = Item.new("EMF", preload("res://ui/menu/assets/restart.png"), null, ItemManager.ItemType.UIONLY)
	#emf.set_ui_scene(preload("res://items/emf_reader/emf_reader_ui.tscn"))
	#ItemManager.add_item_to_slot(emf, 0)
	
	# Thermometer
	var thermometer: Item = Item.new("Thermometer", preload("res://items/thermometer/assets/thermometer_32.png"), null, ItemManager.ItemType.UIONLY)
	thermometer.set_ui_scene(preload("res://items/thermometer/thermometer.tscn"))
	ItemManager.add_item_to_slot(thermometer, 0)
	
	# Book
	var book: Item = Item.new("Buch", preload("res://ui/menu/assets/menu.png"), BookEffect.new(), ItemManager.ItemType.PLACEABLE)
	book.set_place_texture(preload("res://ui/menu/assets/menu.png"))
	ItemManager.add_item_to_slot(book, 2)
	
	# Thermometer
	var thermo: Item = Item.new("Thermometer", preload("res://ui/menu/assets/quit.png"), null, ItemManager.ItemType.UIONLY)
	ItemManager.add_item_to_slot(thermo, 3)
	
	# Flashlight
	# Die Textur ist oversized, falls jemand nen Fix findet bitte hier auch xd
	var flashlight_texture : Texture = preload("res://ui/menu/assets/flashlight.png")
	var flashlight : Item = Item.new("Flashlight", preload("res://ui/menu/assets/quit.png"), LightEffect.new(), ItemManager.ItemType.USEABLE)
	ItemManager.add_item_to_slot(flashlight, 1)
