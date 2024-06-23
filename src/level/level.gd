extends Node2D

@export var hotbar_items: Array[ItemData]
@export var backpack_items: Array[ItemData]
@export var items: Array[ItemData]

@onready var map: Node2D = $Map

func _ready() -> void:
	init_global()
	load_items()
	Global.inventory_updated.emit()
	OuijaAsk.set_questions()
	Global.main_scene.save_game_manager.load_game()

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
	Global.items = items


func load_level() -> void:
	Global.main_scene.load_with_loadscreen("res://level/maps/mansion/mansion.tscn", map)

func load_items() -> void:
	Global.player.backpack.clear_inventory()
	for item in hotbar_items:
		Global.player.inventory.add_item_to_first_free_slot(item.data_to_item())

	for item in backpack_items:
		Global.player.backpack.add_item_to_first_free_slot(item.data_to_item())
