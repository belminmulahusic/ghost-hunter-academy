class_name PlayerInventory
extends Node

@export var inventory_size := 4
@export var node_path_override: PlayerInventory

var inventory: Array[Item]
var active_slot_index := 0

func _ready() -> void:
	inventory.resize(inventory_size)

func is_slot_free(slot: int = -1) -> bool:
	return inventory[active_slot_index if slot == -1 else slot] == null

func add_item(item: Item) -> void:
	add_item_to_slot(item, active_slot_index)

func add_item_to_slot(item: Item, slot: int) -> void:
	if slot < 0 or slot > inventory_size:
		return
	if inventory[slot] != null:
		return

	inventory[slot] = item
	return

func add_item_to_first_free_slot(item: Item) -> void:
	for i in range(inventory.size()):
		if inventory[i] == null:
			inventory[i] = item
			return
	var orig_size := inventory.size()
	inventory.resize(orig_size * 2 + 4)
	add_item_to_slot(item, orig_size)

func remove_item() -> void:
	if active_slot_index < 0 or active_slot_index > inventory.size():
		return
	if inventory[active_slot_index] == null:
		return

	inventory[active_slot_index] = null
	return

func remove_item_from_slot(slot: int) -> void:
	if slot < 0 or slot > inventory.size():
		return

	inventory[slot] = null
	return

func swap_item(other_inventory: PlayerInventory, slot: int) -> void:
	if slot < 0 or slot > other_inventory.inventory.size():
		return

	var other_item: Item = other_inventory.inventory[slot]
	other_inventory.inventory[slot] = inventory[active_slot_index]
	inventory[active_slot_index] = other_item

func clear_inventory() -> void:
	for i in inventory.size():
		remove_item_from_slot(i)
	active_slot_index = 0

func on_save(data: Array[BaseSaveData]) -> void:
	var path := get_path()
	if node_path_override != null:
		path = node_path_override.get_path()

	data.append_array(
		inventory.filter(func(item: Item) -> bool: return item and item.is_consumable).map(
			func(item: Item) -> ItemSaveData: return ItemSaveData.new(item.id, path)
		)
	)

func on_load(data: BaseSaveData) -> void:
	var item_data := data as ItemSaveData
	add_item_to_first_free_slot(
		(
			(Global
			. items
			. filter(func(item: ItemData) -> bool: return item.id == item_data.id)
			. front() as ItemData)
			. data_to_item()
		)
	)
