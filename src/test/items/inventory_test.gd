# gdlint: disable = max-public-methods
# GdUnit generated TestSuite
class_name PlayerInventoryTest
extends GdUnitTestSuite
@warning_ignore("unused_parameter")
@warning_ignore("return_value_discarded")

# gdlint: disable = constant-name
# TestSuite generated from
const __source = "res://items/inventory.gd"


func test_is_slot_free_returns_true_for_new_inventories() -> void:
	var inventory: PlayerInventory = auto_free(PlayerInventory.new())
	inventory.inventory.resize(5)

	assert_bool(inventory.is_slot_free()).is_true()


func test_is_slot_free_returns_true_if_specified_slot_is_empty() -> void:
	var inventory: PlayerInventory = auto_free(PlayerInventory.new())
	inventory.inventory.resize(5)

	assert_bool(inventory.is_slot_free(1)).is_true()


func test_is_slot_free_returns_false_if_specified_slot_is_not_empty() -> void:
	var inventory: PlayerInventory = auto_free(PlayerInventory.new())
	inventory.inventory.resize(5)
	inventory.inventory[1] = auto_free(Item.new(0, "Test", null, Item.ItemType.USEABLE))

	assert_bool(inventory.is_slot_free(1)).is_false()


func test_is_slot_free_returns_false_if_active_slot_is_not_empty() -> void:
	var inventory: PlayerInventory = auto_free(PlayerInventory.new())
	inventory.inventory.resize(5)
	inventory.inventory[1] = auto_free(Item.new(0, "Test", null, Item.ItemType.USEABLE))
	inventory.active_slot_index = 1

	assert_bool(inventory.is_slot_free(1)).is_false()


func test_is_slot_free_returns_false_for_invalid_indizes() -> void:
	var inventory: PlayerInventory = auto_free(PlayerInventory.new())
	inventory.inventory.resize(5)

	assert_bool(inventory.is_slot_free(6)).is_false()


func test_add_item_to_slot_does_not_error_with_invalid_indizes() -> void:
	var inventory: PlayerInventory = auto_free(PlayerInventory.new())
	inventory.inventory.resize(1)
	var insert_item: Item = auto_free(Item.new(0, "NewItem", null, Item.ItemType.USEABLE))
	assert_error(func() -> void: inventory.add_item_to_slot(insert_item, -1)).is_success()
	assert_error(func() -> void: inventory.add_item_to_slot(insert_item, 1)).is_success()


func test_add_item_to_slot_does_not_insert_with_invalid_indizes() -> void:
	var inventory: PlayerInventory = auto_free(PlayerInventory.new())
	inventory.inventory.resize(2)
	var insert_item: Item = auto_free(Item.new(0, "NewItem", null, Item.ItemType.USEABLE))

	inventory.add_item_to_slot(insert_item, -1)
	inventory.add_item_to_slot(insert_item, 2)

	assert_array(inventory.inventory.filter(func(x: Item) -> bool: return x != null)).is_empty()


func test_add_item_to_slot_does_not_insert_in_full_slot() -> void:
	var inventory: PlayerInventory = auto_free(PlayerInventory.new())
	inventory.inventory.resize(5)
	var insert_item: Item = auto_free(Item.new(0, "NewItem", null, Item.ItemType.USEABLE))
	inventory.inventory[2] = auto_free(Item.new(22, "AlreadyThere", null, Item.ItemType.USEABLE))

	inventory.add_item_to_slot(insert_item, 2)

	assert_array(inventory.inventory.filter(func(x: Item) -> bool: return x != null)).has_size(1)
	assert_int(inventory.inventory[2].id).is_equal(22)


func test_add_item_to_slot_insert_when_slot_is_empty() -> void:
	var inventory: PlayerInventory = auto_free(PlayerInventory.new())
	inventory.inventory.resize(5)
	var insert_item: Item = auto_free(Item.new(11, "NewItem", null, Item.ItemType.USEABLE))

	inventory.add_item_to_slot(insert_item, 2)

	assert_array(inventory.inventory.filter(func(x: Item) -> bool: return x != null)).has_size(1)
	assert_int(inventory.inventory[2].id).is_equal(11)


func test_add_item_does_not_error_with_invalid_indizes() -> void:
	var inventory: PlayerInventory = auto_free(PlayerInventory.new())
	inventory.inventory.resize(1)
	var insert_item: Item = auto_free(Item.new(0, "NewItem", null, Item.ItemType.USEABLE))

	inventory.active_slot_index = -1
	assert_error(func() -> void: inventory.add_item(insert_item)).is_success()

	inventory.active_slot_index = 1
	assert_error(func() -> void: inventory.add_item(insert_item)).is_success()


func test_add_item_not_insert_with_invalid_indizes() -> void:
	var inventory: PlayerInventory = auto_free(PlayerInventory.new())
	inventory.inventory.resize(2)
	var insert_item: Item = auto_free(Item.new(0, "NewItem", null, Item.ItemType.USEABLE))

	inventory.active_slot_index = -1
	inventory.add_item(insert_item)

	inventory.active_slot_index = 2
	inventory.add_item(insert_item)

	assert_array(inventory.inventory.filter(func(x: Item) -> bool: return x != null)).is_empty()


func test_add_item_does_not_insert_in_full_slot() -> void:
	var inventory: PlayerInventory = auto_free(PlayerInventory.new())
	inventory.inventory.resize(5)
	var insert_item: Item = auto_free(Item.new(0, "NewItem", null, Item.ItemType.USEABLE))
	inventory.inventory[2] = auto_free(Item.new(22, "AlreadyThere", null, Item.ItemType.USEABLE))

	inventory.active_slot_index = 2
	inventory.add_item(insert_item)

	assert_array(inventory.inventory.filter(func(x: Item) -> bool: return x != null)).has_size(1)
	assert_int(inventory.inventory[2].id).is_equal(22)


func test_add_item_insert_when_slot_is_empty() -> void:
	var inventory: PlayerInventory = auto_free(PlayerInventory.new())
	inventory.inventory.resize(5)
	var insert_item: Item = auto_free(Item.new(11, "NewItem", null, Item.ItemType.USEABLE))

	inventory.active_slot_index = 2
	inventory.add_item(insert_item)

	assert_array(inventory.inventory.filter(func(x: Item) -> bool: return x != null)).has_size(1)
	assert_int(inventory.inventory[2].id).is_equal(11)


func test_add_item_to_first_free_slot_adds_item_to_first_slot_when_inv_empty() -> void:
	var inventory: PlayerInventory = auto_free(PlayerInventory.new())
	inventory.inventory.resize(5)
	var insert_item: Item = auto_free(Item.new(11, "NewItem", null, Item.ItemType.USEABLE))

	inventory.add_item_to_first_free_slot(insert_item)

	assert_array(inventory.inventory.filter(func(x: Item) -> bool: return x != null)).has_size(1)
	assert_int(inventory.inventory[0].id).is_equal(11)


func test_add_item_to_first_free_slot_adds_item_to_second_slot_when_first_has_item() -> void:
	var inventory: PlayerInventory = auto_free(PlayerInventory.new())
	inventory.inventory.resize(5)
	var insert_item: Item = auto_free(Item.new(11, "NewItem", null, Item.ItemType.USEABLE))
	inventory.inventory[0] = auto_free(Item.new(22, "AlreadyThere", null, Item.ItemType.USEABLE))

	inventory.add_item_to_first_free_slot(insert_item)

	assert_array(inventory.inventory.filter(func(x: Item) -> bool: return x != null)).has_size(2)
	assert_int(inventory.inventory[1].id).is_equal(11)


func test_add_item_to_first_free_slot_adds_item_in_between_when_first_and_third_has_item() -> void:
	var inventory: PlayerInventory = auto_free(PlayerInventory.new())
	inventory.inventory.resize(5)
	var insert_item: Item = auto_free(Item.new(11, "NewItem", null, Item.ItemType.USEABLE))
	inventory.inventory[0] = auto_free(Item.new(22, "AlreadyThere", null, Item.ItemType.USEABLE))
	inventory.inventory[2] = auto_free(Item.new(44, "AlreadyThere2", null, Item.ItemType.USEABLE))

	inventory.add_item_to_first_free_slot(insert_item)

	assert_array(inventory.inventory.filter(func(x: Item) -> bool: return x != null)).has_size(3)
	assert_int(inventory.inventory[1].id).is_equal(11)


func test_remove_item_does_not_error_when_active_slot_is_invalid() -> void:
	var inventory: PlayerInventory = auto_free(PlayerInventory.new())
	inventory.inventory.resize(5)
	inventory.inventory[0] = auto_free(Item.new(22, "AlreadyThere", null, Item.ItemType.USEABLE))
	inventory.inventory[2] = auto_free(Item.new(44, "AlreadyThere2", null, Item.ItemType.USEABLE))

	inventory.active_slot_index = -1
	assert_error(func() -> void: inventory.remove_item()).is_success()

	inventory.active_slot_index = 5
	assert_error(func() -> void: inventory.remove_item()).is_success()


func test_remove_item_does_nothing_when_active_slot_is_invalid() -> void:
	var inventory: PlayerInventory = auto_free(PlayerInventory.new())
	inventory.inventory.resize(5)
	inventory.inventory[0] = auto_free(Item.new(22, "AlreadyThere", null, Item.ItemType.USEABLE))
	inventory.inventory[2] = auto_free(Item.new(44, "AlreadyThere2", null, Item.ItemType.USEABLE))

	inventory.active_slot_index = -1
	inventory.remove_item()

	inventory.active_slot_index = 5
	inventory.remove_item()

	assert_array(inventory.inventory.filter(func(x: Item) -> bool: return x != null)).has_size(2)


func test_remove_item_does_nothing_when_active_slot_is_empty() -> void:
	var inventory: PlayerInventory = auto_free(PlayerInventory.new())
	inventory.inventory.resize(5)
	inventory.inventory[0] = auto_free(Item.new(22, "AlreadyThere", null, Item.ItemType.USEABLE))
	inventory.inventory[2] = auto_free(Item.new(44, "AlreadyThere2", null, Item.ItemType.USEABLE))

	inventory.active_slot_index = 1
	inventory.remove_item()

	assert_array(inventory.inventory.filter(func(x: Item) -> bool: return x != null)).has_size(2)


func test_remove_item_removes_item() -> void:
	var inventory: PlayerInventory = auto_free(PlayerInventory.new())
	inventory.inventory.resize(5)
	inventory.inventory[0] = auto_free(Item.new(22, "AlreadyThere", null, Item.ItemType.USEABLE))
	inventory.inventory[2] = auto_free(Item.new(44, "AlreadyThere2", null, Item.ItemType.USEABLE))

	inventory.active_slot_index = 2
	inventory.remove_item()

	assert_array(inventory.inventory.filter(func(x: Item) -> bool: return x != null)).has_size(1)
	assert_object(inventory.inventory[2]).is_null()


func test_remove_item_from_flot_does_not_error_when_slot_is_invalid() -> void:
	var inventory: PlayerInventory = auto_free(PlayerInventory.new())
	inventory.inventory.resize(5)
	inventory.inventory[0] = auto_free(Item.new(22, "AlreadyThere", null, Item.ItemType.USEABLE))
	inventory.inventory[2] = auto_free(Item.new(44, "AlreadyThere2", null, Item.ItemType.USEABLE))

	assert_error(func() -> void: inventory.remove_item_from_slot(-1)).is_success()

	assert_error(func() -> void: inventory.remove_item_from_slot(5)).is_success()


func test_remove_item_from_slot_does_nothing_when_slot_is_invalid() -> void:
	var inventory: PlayerInventory = auto_free(PlayerInventory.new())
	inventory.inventory.resize(5)
	inventory.inventory[0] = auto_free(Item.new(22, "AlreadyThere", null, Item.ItemType.USEABLE))
	inventory.inventory[2] = auto_free(Item.new(44, "AlreadyThere2", null, Item.ItemType.USEABLE))

	inventory.remove_item_from_slot(-1)
	inventory.remove_item_from_slot(5)

	assert_array(inventory.inventory.filter(func(x: Item) -> bool: return x != null)).has_size(2)


func test_remove_item_from_slot_does_nothing_when_slot_is_empty() -> void:
	var inventory: PlayerInventory = auto_free(PlayerInventory.new())
	inventory.inventory.resize(5)
	inventory.inventory[0] = auto_free(Item.new(22, "AlreadyThere", null, Item.ItemType.USEABLE))
	inventory.inventory[2] = auto_free(Item.new(44, "AlreadyThere2", null, Item.ItemType.USEABLE))

	inventory.remove_item_from_slot(1)

	assert_array(inventory.inventory.filter(func(x: Item) -> bool: return x != null)).has_size(2)


func test_remove_item_from_slot_removes_item() -> void:
	var inventory: PlayerInventory = auto_free(PlayerInventory.new())
	inventory.inventory.resize(5)
	inventory.inventory[0] = auto_free(Item.new(22, "AlreadyThere", null, Item.ItemType.USEABLE))
	inventory.inventory[2] = auto_free(Item.new(44, "AlreadyThere2", null, Item.ItemType.USEABLE))

	inventory.remove_item_from_slot(2)

	assert_array(inventory.inventory.filter(func(x: Item) -> bool: return x != null)).has_size(1)
	assert_object(inventory.inventory[2]).is_null()


func test_swap_item_does_not_error_on_invalid_slots() -> void:
	var inventory1: PlayerInventory = auto_free(PlayerInventory.new())
	var inventory2: PlayerInventory = auto_free(PlayerInventory.new())

	inventory1.inventory.resize(1)
	inventory2.inventory.resize(1)

	assert_error(func() -> void: inventory1.swap_item(inventory2, -1)).is_success()
	assert_error(func() -> void: inventory1.swap_item(inventory2, 1)).is_success()


func test_swap_item_does_not_error_on_invalid_active_slots() -> void:
	var inventory1: PlayerInventory = auto_free(PlayerInventory.new())
	var inventory2: PlayerInventory = auto_free(PlayerInventory.new())

	inventory1.inventory.resize(1)
	inventory2.inventory.resize(2)

	inventory1.active_slot_index = -1
	assert_error(func() -> void: inventory1.swap_item(inventory2, 1)).is_success()

	inventory1.active_slot_index = 1
	assert_error(func() -> void: inventory1.swap_item(inventory2, 1)).is_success()


func test_swap_item_does_not_error_when_other_inv_invalid() -> void:
	var inventory1: PlayerInventory = auto_free(PlayerInventory.new())

	inventory1.inventory.resize(1)

	assert_error(func() -> void: inventory1.swap_item(null, 0)).is_success()


func test_swap_item_does_nothing_when_other_inv_invalid() -> void:
	var inventory1: PlayerInventory = auto_free(PlayerInventory.new())

	inventory1.inventory.resize(1)
	var item: Item = auto_free(Item.new(22, "Item1", null, Item.ItemType.USEABLE))
	inventory1.inventory[0] = item

	inventory1.swap_item(null, 0)

	assert_int(inventory1.inventory[0].id).is_equal(item.id)


func test_swap_item_does_nothing_with_invalid_slots() -> void:
	var inventory1: PlayerInventory = auto_free(PlayerInventory.new())
	var inventory2: PlayerInventory = auto_free(PlayerInventory.new())

	inventory1.inventory.resize(1)
	inventory2.inventory.resize(1)

	var item: Item = auto_free(Item.new(22, "Item1", null, Item.ItemType.USEABLE))
	inventory1.inventory[0] = item

	inventory1.swap_item(inventory2, -1)

	assert_int(inventory1.inventory[0].id).is_equal(item.id)
	assert_object(inventory2.inventory[0]).is_null()


func test_swap_item_does_nothing_with_invalid_active_slots() -> void:
	var inventory1: PlayerInventory = auto_free(PlayerInventory.new())
	var inventory2: PlayerInventory = auto_free(PlayerInventory.new())

	inventory1.inventory.resize(1)
	inventory2.inventory.resize(1)

	var item: Item = auto_free(Item.new(22, "Item1", null, Item.ItemType.USEABLE))
	inventory1.inventory[0] = item

	inventory1.active_slot_index = -1
	inventory1.swap_item(inventory2, 0)

	assert_int(inventory1.inventory[0].id).is_equal(item.id)
	assert_object(inventory2.inventory[0]).is_null()


func test_swap_item_swaps_two_items() -> void:
	var inventory1: PlayerInventory = auto_free(PlayerInventory.new())
	var inventory2: PlayerInventory = auto_free(PlayerInventory.new())

	inventory1.inventory.resize(2)
	inventory2.inventory.resize(2)

	var item1: Item = auto_free(Item.new(22, "Item1", null, Item.ItemType.USEABLE))
	var item2: Item = auto_free(Item.new(44, "Item2", null, Item.ItemType.USEABLE))

	inventory1.inventory[0] = item1
	inventory2.inventory[1] = item2

	inventory1.active_slot_index = 0
	inventory1.swap_item(inventory2, 1)

	assert_int(inventory1.inventory[0].id).is_equal(item2.id)
	assert_int(inventory2.inventory[1].id).is_equal(item1.id)


func test_swap_item_swaps_item_with_null() -> void:
	var inventory1: PlayerInventory = auto_free(PlayerInventory.new())
	var inventory2: PlayerInventory = auto_free(PlayerInventory.new())

	inventory1.inventory.resize(2)
	inventory2.inventory.resize(2)

	var item1: Item = auto_free(Item.new(22, "Item1", null, Item.ItemType.USEABLE))

	inventory1.inventory[0] = item1

	inventory1.active_slot_index = 0
	inventory1.swap_item(inventory2, 1)

	assert_object(inventory1.inventory[0]).is_null()
	assert_int(inventory2.inventory[1].id).is_equal(item1.id)


func test_swap_item_both_empty() -> void:
	var inventory1: PlayerInventory = auto_free(PlayerInventory.new())
	var inventory2: PlayerInventory = auto_free(PlayerInventory.new())

	inventory1.inventory.resize(2)
	inventory2.inventory.resize(2)

	var item1: Item = auto_free(Item.new(22, "Item1", null, Item.ItemType.USEABLE))
	var item2: Item = auto_free(Item.new(44, "Item2", null, Item.ItemType.USEABLE))

	inventory1.inventory[0] = item1
	inventory2.inventory[1] = item2

	inventory1.active_slot_index = 1
	inventory1.swap_item(inventory2, 0)

	assert_object(inventory1.inventory[0]).is_not_null()
	assert_object(inventory2.inventory[0]).is_null()
	assert_object(inventory1.inventory[1]).is_null()
	assert_object(inventory2.inventory[1]).is_not_null()


func test_inventory_size_not_smaller_than_1() -> void:
	var scene: PlayerInventory = auto_free(
		(load("res://items/inventory.tscn") as PackedScene).instantiate()
	)
	scene.inventory_size = 0

	var runner := scene_runner(scene)

	assert_array(runner.get_property("inventory")).has_size(1)
