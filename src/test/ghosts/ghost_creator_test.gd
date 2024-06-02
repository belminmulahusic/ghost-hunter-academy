# GdUnit generated TestSuite
class_name GhostCreatorTest
extends GdUnitTestSuite
@warning_ignore("unused_parameter")
@warning_ignore("return_value_discarded")

# gdlint: disable = constant-name
# TestSuite generated from
const __source = "res://ghosts/ghost_creator.gd"


func test_get_random_ghost_not_null() -> void:
	var ghost_list: GhostCreator = auto_free(GhostCreator.new())
	assert_object(ghost_list.get_random_ghost()).is_not_null()
