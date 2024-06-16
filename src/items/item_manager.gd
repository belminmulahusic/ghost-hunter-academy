extends Node

signal inventory_updated  # emit when inventory is changed
signal storage_updated  # emit when inventory is changed

enum ItemType { USEABLE, PLACEABLE, UIONLY }

var inventory: Array[Item]
var storage: Array[Item]
var inventory_size := 4
var storage_size := 32
var active_slot_index := 0
var active_backpack_slot_index := 0

var exorcism_cooldown_time: SceneTreeTimer


func _ready() -> void:
	inventory.resize(inventory_size)
	storage.resize(storage_size)
	inventory_updated.emit()


func is_slot_free(slot: int = -1) -> bool:
	return inventory[active_slot_index if slot == -1 else slot] == null

func is_backpack_slot_free(slot: int = -1) -> bool:
	return storage[active_backpack_slot_index if slot == -1 else slot] == null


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


func add_item_to_backpack(item: Item) -> void:
	for i in range(storage.size()):
		if storage[i] == null:
			storage[i] = item
			return

func add_item_to_backpack_slot(item: Item, slot: int) -> void:
	if slot < 0 or slot > storage.size():
		return
	if storage[slot] != null:
		return

	storage[slot] = item
	return

func remove_item_from_backpack(slot: int) -> void:
	if slot < 0 or slot > storage.size():
		return
	if storage[slot] == null:
		return

	storage[slot] = null
	return

func swap_item(hotbar_slot: int) -> void:
	if hotbar_slot < 0 or hotbar_slot > inventory.size():
		return

	var hotbar_item: Item = inventory[hotbar_slot]
	inventory[hotbar_slot] = storage[active_backpack_slot_index]
	storage[active_backpack_slot_index] = hotbar_item

func clear_inventory() -> void:
	for i in inventory_size:
		active_slot_index = i
		remove_item()
	for i in storage.size():
		remove_item_from_backpack(i)
	active_slot_index = 0
	exorcism_cooldown_time = null

func is_on_exorcism_cooldown() -> bool:
	return exorcism_cooldown_time and exorcism_cooldown_time.time_left > 0

func start_exorcism_cooldown(initial: int) -> void:
	exorcism_cooldown_time = Global.current_scene.get_tree().create_timer(initial)
