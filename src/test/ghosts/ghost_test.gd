# GdUnit generated TestSuite
class_name GhostTest
extends GdUnitTestSuite
@warning_ignore("unused_parameter")
@warning_ignore("return_value_discarded")

# gdlint: disable = constant-name
# TestSuite generated from
const __source = "res://ghosts/Scripts/ghost.gd"


func test_ghost_creation() -> void:
	var ghost1 := GhostData.new("Timmy", 0.8, Vector2(0, 9))
	assert_str(ghost1.name).is_not_null()
