class_name PlayerInventory
extends Node

@export var save_group_name := "inventory_save"
@export var inventory_size := 4

## the contents of the inventory
var inventory: Array[Item]

## current active slot
var active_slot_index := 0

func _ready() -> void:
	inventory.resize(inventory_size if inventory_size > 0 else 1)

## checks if the given slot is free. Without a slot or with -1 as slot
## it checks if the active slot is free.
func is_slot_free(slot: int = -1) -> bool:
	if slot < -2 or slot >= inventory.size():
		return false
	return inventory[active_slot_index if slot == -1 else slot] == null

## adds the given item to the active slot if free.
func add_item(item: Item) -> void:
	add_item_to_slot(item, active_slot_index)

## adds the given item to the given slot if free.
func add_item_to_slot(item: Item, slot: int) -> void:
	if slot < 0 or slot >= inventory.size():
		return
	if inventory[slot] != null:
		return

	inventory[slot] = item
	return

## adds the given item to the first free slot.
## resizes inventory whenn full.
func add_item_to_first_free_slot(item: Item) -> void:
	for i in range(inventory.size()):
		if inventory[i] == null:
			inventory[i] = item
			return
	var orig_size := inventory.size()
	inventory.resize(orig_size * 2 + 4)
	add_item_to_slot(item, orig_size)

## removes item from active slot
func remove_item() -> void:
	if active_slot_index < 0 or active_slot_index >= inventory.size():
		return

	inventory[active_slot_index] = null
	return

## removes item from given slot
func remove_item_from_slot(slot: int) -> void:
	if slot < 0 or slot >= inventory.size():
		return

	inventory[slot] = null
	return

## swaps item in active slot with item in slot from given inventory.
func swap_item(other_inventory: PlayerInventory, slot: int) -> void:
	if not other_inventory:
		return

	if slot < 0 or slot >= other_inventory.inventory.size():
		return
	if active_slot_index < 0 or active_slot_index >= inventory.size():
		return

	var other_item: Item = other_inventory.inventory[slot]
	other_inventory.inventory[slot] = inventory[active_slot_index]
	inventory[active_slot_index] = other_item

## removes all items from inventory
func clear_inventory() -> void:
	for i in inventory.size():
		remove_item_from_slot(i)
	active_slot_index = 0

## executes when the game is saved
func on_save(data: Array[BaseSaveData]) -> void:
	data.append_array(
		inventory.filter(func(item: Item) -> bool: return item and item.is_consumable).map(
			func(item: Item) -> ItemSaveData: return ItemSaveData.new(item.id, save_group_name)
		)
	)

## executes when the game is loaded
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
