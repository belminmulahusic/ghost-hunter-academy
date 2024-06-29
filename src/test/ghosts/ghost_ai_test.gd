# GdUnit generated TestSuite
class_name GhostMainTest
extends GdUnitTestSuite
@warning_ignore('unused_parameter')
@warning_ignore('return_value_discarded')

# gdlint: disable = constant-name
# TestSuite generated from
const __source = 'res://ghosts/ghost_ai.gd'


func test_update_state_is_correct_after_changed_direction() -> void:
	var main_scene: GhostMain = auto_free(GhostMain.new())
	main_scene.roaming_state_script = auto_free(Roaming.new())
	var roaming_script := main_scene.roaming_state_script
	roaming_script.state = roaming_script.State.IDLE
	roaming_script.direction = Vector2(0, 0)
	roaming_script.update_state()
	assert_that(roaming_script.state).is_equal(roaming_script.State.IDLE)

	roaming_script.state = roaming_script.State.IDLE
	roaming_script.direction = Vector2(1, 0)
	roaming_script.update_state()
	assert_that(roaming_script.state).is_equal(roaming_script.State.WALKING)

	roaming_script.state = roaming_script.State.WALKING
	roaming_script.direction = Vector2(0, 0)
	roaming_script.update_state()
	assert_that(roaming_script.state).is_equal(roaming_script.State.IDLE)





func test_damage_hitpoints_are_reduced() -> void:
	var main_scene: GhostMain = auto_free(GhostMain.new())
	main_scene.ghost_hurt_texture = auto_free(Texture2D.new())
	main_scene.ghost_sprite = auto_free(Sprite2D.new())
	var expected := main_scene.hitpoints - 1
	main_scene.damage()
	assert_int(main_scene.hitpoints).is_equal(expected)


func test_damage_hitpoints_at_zero_returns_true() -> void:
	var main_scene: GhostMain = auto_free(GhostMain.new())
	main_scene.ghost_hurt_texture = auto_free(Texture2D.new())
	main_scene.ghost_sprite = auto_free(Sprite2D.new())
	main_scene.damage()
	var actual := main_scene.damage()
	assert_bool(actual).is_true()


func test_damage_hitpoints_at_greater_than_zero_returns_false() -> void:
	var main_scene: GhostMain = auto_free(GhostMain.new())
	main_scene.ghost_hurt_texture = auto_free(Texture2D.new())
	main_scene.ghost_sprite = auto_free(Sprite2D.new())
	var actual := main_scene.damage()
	assert_bool(actual).is_false()


func test_change_room() -> void:
	var main_scene: GhostMain = auto_free(GhostMain.new())
	main_scene.roaming_state_script = auto_free(Roaming.new())
	main_scene.roaming_state_script.set_ghost(main_scene)
	var roaming_script := main_scene.roaming_state_script
	roaming_script.old_position = Vector2(10, 20)
	var room_list: Array[Vector2] = (
		[Vector2(10, 20), Vector2(90, 22), Vector2(23, 48), Vector2(89, 10)])
	main_scene.change_room(room_list)
	assert_object(roaming_script.ghost_current_room).is_not_equal(Vector2(10, 20))

