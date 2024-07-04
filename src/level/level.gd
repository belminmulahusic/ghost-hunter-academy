extends Node2D

@export var hotbar_items: Array[ItemData]
@export var backpack_items: Array[ItemData]
@export var items: Array[ItemData]
@export var ap_win_mult: int = 5
@export var ap_base_reward: int = 20

@onready var map: Node2D = $Map

func _ready() -> void:
	Global.level_ended.connect(_on_level_ended)
	init_global()
	load_items()
	Global.load_game.emit()
	OuijaAsk.set_questions()

	Global.input_device_changed.emit(Global.active_input)
	Global.inventory_updated.emit()
	load_level()


func init_global() -> void:
	Global.player = $Player
	Global.hud = $Hud
	Global.item_container = $Items
	Global.is_flashlight_on = false
	Global.player_controls_enabled = true
	Global.is_hiding = false
	Global.is_phone_open = false
	Global.is_playerhelp_open = false
	Global.items = items
	Global.shop = $ShopManager


func load_level() -> void:
	Global.main_scene.load_with_loadscreen("res://level/maps/mansion/mansion.tscn", map)

func load_items() -> void:
	Global.player.backpack.clear_inventory()
	for item in hotbar_items:
		Global.player.inventory.add_item_to_first_free_slot(item.data_to_item())

	for item in backpack_items:
		Global.player.backpack.add_item_to_first_free_slot(item.data_to_item())

func _on_level_ended(is_win: bool) -> void:
	if is_win:
		Global.player.academy_points.add(ap_base_reward * ap_win_mult)
	else:
		Global.player.academy_points.add(ap_base_reward)
	Global.save_game.emit()
