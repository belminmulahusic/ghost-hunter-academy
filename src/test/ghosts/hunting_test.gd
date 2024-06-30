# GdUnit generated TestSuite
class_name HuntingTest
extends GdUnitTestSuite
@warning_ignore('unused_parameter')
@warning_ignore('return_value_discarded')

# gdlint: disable = constant-name
# TestSuite generated from
const __source = 'res://ghosts/hunting.gd'

# Ghost room should change when the hunt starts, if the player is in the room
func test_ghost_not_spawning_in_same_room_as_player() -> void:
	var scene: Hunting = auto_free(Hunting.new())
	var original_position := Vector2(10, 30)
	var room : Room = auto_free(Room.new(20.0, original_position, auto_free(Area2D.new()), []))
	Global.ghost_room = room
	Global.player_room = room
	Global.ghost_spawnpoints = [Vector2(0, 0), Vector2(30, 10), original_position]
	scene.ghost_ai = auto_free(GhostMain.new())
	scene.check_if_same_room()

	assert_vector(scene.ghost_ai.position).is_not_equal(original_position)

# Ghost room shouldnt change when the hunt starts, if the player is not in the room
func test_ghost_spawn_in_room_if_player_not_in_room() -> void:
	var scene: Hunting = auto_free(Hunting.new())
	var original_position := Vector2(10, 30)
	var room : Room = auto_free(Room.new(20.0, original_position, auto_free(Area2D.new()), []))
	var room2 : Room = auto_free(Room.new(20.0, Vector2(0, 30), auto_free(Area2D.new()), []))
	Global.ghost_room = room
	Global.player_room = room2
	Global.ghost_spawnpoints = [Vector2(0, 0), Vector2(30, 10), original_position]
	scene.ghost_ai = auto_free(GhostMain.new())
	scene.ghost_ai.position = Global.ghost_room.ghost_spawnpoint
	scene.check_if_same_room()

	assert_vector(scene.ghost_ai.position).is_equal(room.ghost_spawnpoint)


func test_check_ghost_gets_player_position_while_hunting() -> void:
	var scene: Hunting = auto_free(Hunting.new())
	scene.ghost_ai = auto_free(GhostMain.new())
	scene.ghost_ai.pathfinder = auto_free(NavigationAgent2D.new())
	Global.player = auto_free(PlayerCharacter.new())
	Global.player.position = Vector2(0, 1)
	scene.ghost_ai.line_of_sight = false
	scene.check_line_of_sight(true)

	assert_bool(scene.ghost_ai.line_of_sight).is_true()
	assert_vector(Global.player.position).is_equal(scene.ghost_ai.pathfinder.target_position)




func test_check_ghost_gets_player_position_if_not_hit() -> void:
	var scene: Hunting = auto_free(Hunting.new())
	scene.ghost_ai = auto_free(GhostMain.new())
	scene.ghost_ai.pathfinder = auto_free(NavigationAgent2D.new())
	Global.player = auto_free(PlayerCharacter.new())
	Global.player.position = Vector2(0, 1)
	Global.is_hiding = false
	scene.ghost_ai.line_of_sight = true
	scene.chasing = false
	scene.check_line_of_sight(false)
	assert_bool(scene.ghost_ai.line_of_sight).is_false()


func test_check_ghost_cant_chase_player_while_player_hiding() -> void:
	var scene: Hunting = auto_free(Hunting.new())
	scene.ghost_ai = auto_free(GhostMain.new())
	scene.ghost_ai.pathfinder = auto_free(NavigationAgent2D.new())
	Global.player = auto_free(PlayerCharacter.new())
	Global.player.position = Vector2(0, 1)
	Global.is_hiding = true
	scene.ghost_ai.line_of_sight = true
	scene.chasing = false
	scene.check_line_of_sight(true)
	assert_bool(scene.ghost_ai.line_of_sight).is_false()
