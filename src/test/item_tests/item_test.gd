# GdUnit generated TestSuite
class_name ItemTest
extends GdUnitTestSuite
@warning_ignore('unused_parameter')
@warning_ignore('return_value_discarded')

# gdlint: disable = constant-name
# TestSuite generated from
const __source = 'res://items/item.gd'


func test_adjust_position_chooses_closest_spot() -> void:
	var node_a: Node2D = auto_free(Node2D.new())
	node_a.global_position = Vector2(20, 0)

	var node_b: Node2D = auto_free(Node2D.new())
	node_b.global_position = Vector2(10, 0)

	var item := Item.new("TestItem", null, null, ItemManager.ItemType.PLACEABLE)

	var pos_1 := item.adjust_position(Vector2(14, 0), [node_a, node_b], [])
	var pos_2 := item.adjust_position(Vector2(16, 0), [node_a, node_b], [])
	var pos_3 := item.adjust_position(Vector2(15, 0), [node_a, node_b], [])

	assert_vector(pos_1).is_equal(Vector2(10,0))
	assert_vector(pos_2).is_equal(Vector2(20,0))
	assert_vector(pos_3).is_equal(Vector2(20,0))

func test_adjust_position_wont_choose_already_taken_spot() -> void:
	var node_a: Node2D = auto_free(Node2D.new())
	node_a.global_position = Vector2(20, 0)

	var node_b: Node2D = auto_free(Node2D.new())
	node_b.global_position = Vector2(10, 0)

	var placed_item: Node2D = auto_free(Node2D.new())
	placed_item.global_position = Vector2(20, 0)

	var item := Item.new("TestItem", null, null, ItemManager.ItemType.PLACEABLE)

	var pos := item.adjust_position(Vector2(16, 0), [node_a, node_b], [placed_item])

	assert_vector(pos).is_equal(Vector2(10,0))
