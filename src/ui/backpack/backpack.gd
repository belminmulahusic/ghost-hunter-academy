class_name Backpack
extends Control

signal closed

var slot_scene :=  preload("res://ui/backpack/backpack_item_slot.tscn")
var hotbar_scene := preload("res://ui/backpack/backpack_hotbar_slot.tscn")

@onready var container: GridContainer = (
	$Background/MarginContainer/HBoxContainer/ScrollContainer/ItemSlotContainer)
@onready var scroll: ScrollContainer = $Background/MarginContainer/HBoxContainer/ScrollContainer
@onready var hotbar_container: HBoxContainer = $Hotbar/HBoxContainer

func _ready() -> void:
	ItemManager.storage_updated.connect(_update)

func _input(event: InputEvent) -> void:
	if event.is_action_pressed("ui_down"):
		ItemManager.active_backpack_slot_index = (ItemManager.active_backpack_slot_index + 4) % (
				ItemManager.storage.size())
		_update()
	if event.is_action_pressed("ui_up"):
		ItemManager.active_backpack_slot_index = (ItemManager.storage.size() \
				+ ItemManager.active_backpack_slot_index - 4) % ItemManager.storage.size()
		_update()
	if event.is_action_pressed("ui_left"):
		ItemManager.active_backpack_slot_index = (ItemManager.storage.size() \
				+ ItemManager.active_backpack_slot_index - 1) % ItemManager.storage.size()
		_update()
	if event.is_action_pressed("ui_right"):
		ItemManager.active_backpack_slot_index = (ItemManager.active_backpack_slot_index + 1) % (
				ItemManager.storage.size())
		_update()
	if event.is_action_pressed("assign_hotbar_1") or (
			event.is_action_pressed("assign_mod") and event.is_action_pressed("assign_con_hotbar_1")):
		assign_item_to_hotbar(0)
	if event.is_action_pressed("assign_hotbar_2") or (
			event.is_action_pressed("assign_mod") and event.is_action_pressed("assign_con_hotbar_2")):
		assign_item_to_hotbar(1)
	if event.is_action_pressed("assign_hotbar_3") or (
			event.is_action_pressed("assign_mod") and event.is_action_pressed("assign_con_hotbar_3")):
		assign_item_to_hotbar(2)
	if event.is_action_pressed("assign_hotbar_4") or (
			event.is_action_pressed("assign_mod") and event.is_action_pressed("assign_con_hotbar_4")):
		assign_item_to_hotbar(3)

func assign_item_to_hotbar(slot: int) -> void:
	if ItemManager.inventory[slot] and ItemManager.inventory[slot].name == "Flashlight":
		Global.is_flashlight_on = false
	ItemManager.swap_item(slot)
	ItemManager.inventory_updated.emit()
	ItemManager.storage_updated.emit()

func _update() -> void:
	_clear()
	for i in range(ItemManager.storage.size()):
		var slot: BackpackItemSlot = slot_scene.instantiate()
		slot.slot_index = i
		container.add_child(slot)
		if i == ItemManager.active_backpack_slot_index:
			slot.set_active()
	for i in range(ItemManager.inventory.size()):
		var slot: BackpackHotbarSlot = hotbar_scene.instantiate()
		slot.slot_index = i
		slot.hotbar_pressed.connect(_on_hotbar_pressed)
		hotbar_container.add_child(slot)


func _clear() -> void:
	while container.get_child_count() > 0:
		var child := container.get_child(0)
		container.remove_child(child)
		child.queue_free()
	while hotbar_container.get_child_count() > 0:
		var child := hotbar_container.get_child(0)
		hotbar_container.remove_child(child)
		child.queue_free()

func _on_hotbar_pressed(slot: int) -> void:
	assign_item_to_hotbar(slot)


func _on_close_button_pressed() -> void:
	closed.emit()
