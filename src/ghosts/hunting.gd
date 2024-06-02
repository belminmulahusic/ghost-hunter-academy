extends Node

var ghostAI: CharacterBody2D = null
var hunting_speed: float = 50
var current_room: Vector2
var previous_room: Vector2
var chasing: bool
var has_hit: bool
var velocity: Vector2

@export var hit_cooldown: int = 3

func set_ghost(ghost_instance: CharacterBody2D) -> void:
	ghostAI = ghost_instance
	ghostAI.pathfinder.max_speed = hunting_speed

func enter() -> void:
	ghostAI.hunt_timer.start(20)
	ghostAI.position = Global.ghost_room.ghost_spawnpoint
	ghostAI.state_machine.travel("Run")
	Global.current_level.ghost_barriers.set_collision_layer_value(2, false)
	Global.current_level.ghost_barriers.set_collision_mask_value(2, false)
	ghostAI.pathfinder.target_position = Global.player.position
	ghostAI.visible = true

func update(delta: float) -> void:
	var space_state := ghostAI.get_world_2d().direct_space_state
	var result := space_state.intersect_ray(PhysicsRayQueryParameters2D.create(ghostAI.position, Global.player.position, ghostAI.collision_mask, [ghostAI]))
	
	if !result and !has_hit && !Global.is_hiding:
		hunting_speed += 0.013
		ghostAI.line_of_sight = true
		chasing = true
		ghostAI.pathfinder.target_position = Global.player.position
	else:
		ghostAI.line_of_sight = false
		if chasing and not has_hit:
			chasing = false
			ghostAI.last_position_timer.start(0.5)
	
	var next_point: Vector2 = ghostAI.pathfinder.get_next_path_position()
	velocity = (next_point - ghostAI.position).normalized() * hunting_speed
	ghostAI.velocity = velocity
	
	ghostAI.move_and_slide()
	ghostAI.update_animation(velocity.normalized())
	
	if ghostAI.pathfinder.is_navigation_finished():
		searchRooms()

func searchRooms() -> void:
	var random_index: int
	while current_room == previous_room:
		random_index = randi_range(0, Global.ghost_spawnpoints.size() - 1)
		current_room = Global.ghost_spawnpoints[random_index]
	ghostAI.pathfinder.target_position = current_room
	previous_room = current_room

func exit() -> void:
	ghostAI.hunt_timer.stop()
	Global.current_level.ghost_barriers.set_collision_layer_value(2, true)
	Global.current_level.ghost_barriers.set_collision_mask_value(2, true)

func on_hit_timer_timeout() -> void:
	ghostAI.hit_timer.stop()
	has_hit = false

func on_last_position_timer_timeout() -> void:
	ghostAI.last_position_timer.stop()
	if not has_hit:
		ghostAI.pathfinder.target_position = Global.player.position

func let_off_player() -> void:
	has_hit = true
	ghostAI.hit_timer.start(hit_cooldown)
