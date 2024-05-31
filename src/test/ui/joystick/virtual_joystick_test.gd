# GdUnit generated TestSuite
class_name VirtualJoystickTest
extends GdUnitTestSuite
@warning_ignore("unused_parameter")
@warning_ignore("return_value_discarded")

# gdlint: disable = constant-name
# TestSuite generated from
const __source = "res://ui/joystick/virtual_joystick.gd"


func test_is_point_inside_joystick_area_should_be_false_when_outside() -> void:
	var joy: VirtualJoystick = auto_free(VirtualJoystick.new())
	joy.position = Vector2(15, 547)
	joy.size = Vector2(375, 320)

	assert_bool(joy.is_point_inside_joystick_area(Vector2(15, 547) - Vector2(1, 0))).is_false()
	(
		assert_bool(
			joy.is_point_inside_joystick_area(Vector2(15, 547) + Vector2(375, 320) + Vector2(1, 0))
		)
		. is_false()
	)


func test_is_point_inside_joystick_area_should_be_true_when_inside() -> void:
	var joy: VirtualJoystick = auto_free(VirtualJoystick.new())
	joy.position = Vector2(15, 547)
	joy.size = Vector2(375, 320)

	assert_bool(joy.is_point_inside_joystick_area(Vector2(15, 547))).is_true()
	assert_bool(joy.is_point_inside_joystick_area(Vector2(15, 547) + Vector2(10, 10))).is_true()
	assert_bool(joy.is_point_inside_joystick_area(Vector2(15, 547) + Vector2(375, 320))).is_true()
	(
		assert_bool(
			joy.is_point_inside_joystick_area(Vector2(15, 547) + Vector2(375, 320) - Vector2(1, 1))
		)
		. is_true()
	)


func test_get_base_radius() -> void:
	var joy: VirtualJoystick = auto_free(VirtualJoystick.new())
	joy._base = auto_free(Control.new())
	joy._base.size = Vector2(300, 300)
	joy._base.scale = Vector2(0.5, 0.5)

	assert_vector(joy.get_base_radius()).is_equal(Vector2(75, 75))
