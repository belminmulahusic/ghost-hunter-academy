extends Node


var inventory: Array[Item]
var inventory_size := 4
var active_slot_index := 0

enum ItemType {USEABLE, PLACEABLE, UIONLY}

signal inventory_updated # emit when inventory is changed
signal inventory_button_updated # emit when inventory is changed

func _ready() -> void:
	var _size := inventory.resize(inventory_size)
	inventory_updated.emit()

func is_slot_free() -> bool:
	return inventory[active_slot_index] == null

func add_item(item: Item) -> void:
	add_item_to_slot(item, active_slot_index)

func add_item_to_slot(item: Item, slot: int) -> void:
	if slot < 0 or slot > inventory_size:
		return
	if inventory[slot] != null:
		return
	
	inventory[slot] = item
	inventory_updated.emit()
	return

func remove_item() -> void:
	if active_slot_index < 0 or active_slot_index > inventory_size:
		return
	if inventory[active_slot_index] == null:
		return
		
	inventory[active_slot_index] = null
	inventory_updated.emit()
	return

func clear_inventory() -> void:
	for i in inventory_size:
		active_slot_index = i
		remove_item()
	active_slot_index = 0

