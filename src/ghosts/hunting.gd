extends Node

var ghostAI: CharacterBody2D = null
var hunting_speed : int = 50
var previous_room : Vector2
var current_room : Vector2

func set_ghost(ghost_instance: CharacterBody2D) -> void:
	ghostAI = ghost_instance
	ghostAI.pathfinder.max_speed = hunting_speed
	

func enter() -> void:
	# Initialization code for following state
	print("Entering Following State")
	ghostAI.hunt_timer.start(20)
	ghostAI.position = Global.ghost_room.ghost_spawnpoint
	ghostAI.state_machine.travel("Run")
	Global.current_level.ghost_barriers.set_collision_layer_value(2, false)
	Global.current_level.ghost_barriers.set_collision_mask_value(2, false)
	ghostAI.pathfinder.target_position = Global.player.position

func update(delta: float) -> void:
	hunting_speed += 1/60
	#ghostAI.pathfinder.target_position = Global.player.position
	#var next_point : Vector2 = ghostAI.pathfinder.get_next_path_position()
	#var direction : Vector2 = (next_point - ghostAI.position).normalized()
	var space_state := ghostAI.get_world_2d().direct_space_state
	var result := space_state.intersect_ray(PhysicsRayQueryParameters2D.create(ghostAI.position, Global.player.position, ghostAI.collision_mask, [ghostAI]))

	if ghostAI.pathfinder.is_navigation_finished():
		searchRooms()
	
	#ghostAI.velocity = direction * hunting_speed
	if !result:
		ghostAI.line_of_sight = true
		ghostAI.pathfinder.target_position = Global.player.position
	else:
		ghostAI.line_of_sight = false
	var velocity: Vector2
	var next_point : Vector2 = ghostAI.pathfinder.get_next_path_position()
	velocity = (next_point - ghostAI.position).normalized() * hunting_speed
	ghostAI.los.target_position = Global.player.position - ghostAI.position
	ghostAI.velocity = velocity
	ghostAI.move_and_slide()
	ghostAI.update_animation(velocity.normalized())

func searchRooms() -> void:
	var random_index: int
	while current_room == previous_room:
		random_index = randi_range(0, Global.ghost_spawnpoints.size() - 1)
		current_room = Global.ghost_spawnpoints[random_index]
	ghostAI.pathfinder.target_position = current_room
	previous_room = current_room

func exit() -> void:
	# Cleanup code for following state
	print("Exiting Following State")
	ghostAI.hunt_timer.stop()
	Global.current_level.ghost_barriers.set_collision_layer_value(2, true)
	Global.current_level.ghost_barriers.set_collision_mask_value(2, true)
