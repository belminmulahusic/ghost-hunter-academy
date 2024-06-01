# GdUnit generated TestSuite
class_name GhostMainTest
extends GdUnitTestSuite
@warning_ignore("unused_parameter")
@warning_ignore("return_value_discarded")

# gdlint: disable = constant-name
# TestSuite generated from
const __source = "res://ghosts/ghost_main.gd"


func test_update_state_is_correct_after_changed_direction() -> void:
	var main_scene: GhostMain = auto_free(GhostMain.new())

	main_scene.current_state = main_scene.GhostStates.IDLE
	main_scene.direction = Vector2(0, 0)
	main_scene.update_state()
	assert_that(main_scene.current_state).is_equal(main_scene.GhostStates.IDLE)

	main_scene.current_state = main_scene.GhostStates.IDLE
	main_scene.direction = Vector2(1, 0)
	main_scene.update_state()
	assert_that(main_scene.current_state).is_equal(main_scene.GhostStates.ROAMING)

	main_scene.current_state = main_scene.GhostStates.ROAMING
	main_scene.direction = Vector2(0, 0)
	main_scene.update_state()
	assert_that(main_scene.current_state).is_equal(main_scene.GhostStates.IDLE)


func test_change_room() -> void:
	var main_scene: GhostMain = auto_free(GhostMain.new())
	main_scene.old_position = Vector2(10, 20)
	var room_list: Array = [Vector2(10, 20), Vector2(90, 22), Vector2(23, 48), Vector2(89, 10)]
	main_scene.change_room(room_list)
	assert_object(main_scene.ghost_current_room).is_not_equal(Vector2(10, 20))


func test_damage_hitpoints_are_reduced() -> void:
	var main_scene: GhostMain = auto_free(GhostMain.new())
	var expected := main_scene.hitpoints - 1
	main_scene.damage()
	assert_int(main_scene.hitpoints).is_equal(expected)


func test_damage_hitpoints_at_zero_returns_true() -> void:
	var main_scene: GhostMain = auto_free(GhostMain.new())
	main_scene.damage()
	var actual := main_scene.damage()
	assert_bool(actual).is_true()


func test_damage_hitpoints_at_greater_than_zero_returns_false() -> void:
	var main_scene: GhostMain = auto_free(GhostMain.new())
	var actual := main_scene.damage()
	assert_bool(actual).is_false()
