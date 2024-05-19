extends Node

@onready var hud: CanvasLayer = $Hud
@onready var map: Node2D = $Map


func _ready() -> void:
	Global.main_scene = self
	Global.player = $Player
	Global.ghost = $Ghost
	Global.hud = $Hud
	item_loadout()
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
	ItemManager.add_item_to_slot(Item.new("EMF", preload("res://ui/menu/assets/restart.png"), preload("res://items/emfreader_ui.tscn"), "Test", ItemManager.ItemType.NOTHING), 0)
	ItemManager.add_item_to_slot(Item.new("Taschenlampe", preload("res://ui/menu/assets/settings.png"), null, "Test", ItemManager.ItemType.USEABLE), 1)
	ItemManager.add_item_to_slot(Item.new("Buch", preload("res://ui/menu/assets/menu.png"), null, "Test", ItemManager.ItemType.PLACEABLE), 2)
	ItemManager.add_item_to_slot(Item.new("Thermometer", preload("res://ui/menu/assets/quit.png"), null, "Test", ItemManager.ItemType.NOTHING), 3)
