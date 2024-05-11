# GdUnit generated TestSuite
class_name GhostMainTest
extends GdUnitTestSuite
@warning_ignore('unused_parameter')
@warning_ignore('return_value_discarded')

# TestSuite generated from
const __source = 'res://ghosts/ghost_main.gd'


func test_update_state_is_correct_after_changed_direction() -> void:
	var main_scene : CharacterBody2D = auto_free(load(__source).new())
	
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
	
