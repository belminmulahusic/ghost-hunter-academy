extends Node

var ghostAI: CharacterBody2D = null
var hunting_speed : float = 50
var previous_room : Vector2
var current_room : Vector2
var last_seen_room : Room
var chasing : bool
var has_hit : bool
var collided : bool
var avoidance_reached : bool
var velocity: Vector2

@export var hit_cooldown : int = 3

var temp : int = 0

func set_ghost(ghost_instance: CharacterBody2D) -> void:
	ghostAI = ghost_instance
	ghostAI.pathfinder.max_speed = hunting_speed
	

func enter() -> void:
	# Initialization code for following state
	print("Entering Following State")
	print(ghostAI.pathfinder.avoidance_enabled)
	ghostAI.hunt_timer.start(20)
	ghostAI.position = Global.ghost_room.ghost_spawnpoint
	ghostAI.state_machine.travel("Run")
	Global.current_level.ghost_barriers.set_collision_layer_value(2, false)
	Global.current_level.ghost_barriers.set_collision_mask_value(2, false)
	ghostAI.pathfinder.target_position = Global.player.position
	ghostAI.pathfinder.debug_enabled = false
	avoidance_reached = true
	ghostAI.position = Global.player.position

func update(delta: float) -> void:
	#ghostAI.pathfinder.target_position = Global.player.position
	#var next_point : Vector2 = ghostAI.pathfinder.get_next_path_position()
	#var direction : Vector2 = (next_point - ghostAI.position).normalized()
	var space_state := ghostAI.get_world_2d().direct_space_state
	var result := space_state.intersect_ray(PhysicsRayQueryParameters2D.create(ghostAI.position, Global.player.position, ghostAI.collision_mask, [ghostAI]))


	if ghostAI.pathfinder.is_navigation_finished():
		#print("reached destination")
		if !avoidance_reached:
			avoidance_reached = true
			ghostAI.pathfinder.target_position = Global.player.position
		else:
			searchRooms()
		#ghostAI.velocity = direction * hunting_speed
	if !result && !has_hit && !collided && avoidance_reached:
		hunting_speed += 0.013
		ghostAI.line_of_sight = true
		chasing = true
		var target_pos : Vector2 = ghostAI.pathfinder.target_position
		ghostAI.pathfinder.target_position = Global.player.position
	else:
		ghostAI.line_of_sight = false
		if chasing && !has_hit:
			chasing = false
			ghostAI.last_position_timer.start(1)
	
	
	
	if !collided:
		var next_point : Vector2 = ghostAI.pathfinder.get_next_path_position()
		velocity = (next_point - ghostAI.position).normalized() * hunting_speed
		#ghostAI.los.target_position = Global.player.position - ghostAI.position
		ghostAI.velocity = velocity
	else:
		print("avoiding obstacle")
		print(ghostAI.velocity)
		#velocity = ghostAI.velocity * -1
		print(velocity)
		avoidance_reached = false
		var direction : Vector2 = velocity
		#if direction.x < 0 and direction.y > 0:
			#ghostAI.pathfinder.target_position = ghostAI.position + Vector2(-30, -5)
		#elif direction.x > 0 and direction.y > 0:
			#ghostAI.pathfinder.target_position = ghostAI.position + Vector2(30, -5)
			#
			#
		#elif direction.x > 0 and direction.y < 0:
			#ghostAI.pathfinder.target_position = ghostAI.position + Vector2(30, 5)
		#elif direction.x < 0 and direction.y < 0:
			#ghostAI.pathfinder.target_position = ghostAI.position + Vector2(-30, 5)
			#
			
			#
		#elif direction.x > 0 and direction.y <= 0:
			#ghostAI.pathfinder.target_position = ghostAI.position + Vector2(30, 0)
		#elif direction.x < 0 and direction.y <= 0:
			#ghostAI.pathfinder.target_position = ghostAI.position + Vector2(30, 0)
			#
			#
			#
			#
		#elif direction.x < 0 and direction.y <= 0:
			#ghostAI.pathfinder.target_position = ghostAI.position + Vector2(30, 0)
		#elif direction.x < 0 and direction.y <= 0:
			#ghostAI.pathfinder.target_position = ghostAI.position + Vector2(30, 0)
		
		var next_point : Vector2 = ghostAI.pathfinder.get_next_path_position()
		velocity = (next_point - ghostAI.position).normalized() * hunting_speed
			#velocity += Vector2(-5, 0)
		
		
		ghostAI.velocity = velocity
	
	
	#ghostAI.los.target_position = velocity.normalized()*25
	if ghostAI.move_and_slide():
		collided = true
	else:
		collided = false
	ghostAI.update_animation(velocity.normalized())
	
	
	
	#if ghostAI.los.is_colliding():
		#if ghostAI.los.get_collider() is CharacterBody2D && !has_hit:
			#has_hit = true
			#ghostAI.hit_timer.start(hit_cooldown)
			#temp += 1
			#print("Hit!")
			#print(temp)
	#
	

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

func on_hit_timer_timeout() -> void:
	ghostAI.hit_timer.stop()
	has_hit = false


func on_last_position_timer_timeout() -> void:
	ghostAI.last_position_timer.stop()
	if !collided && !has_hit:
		ghostAI.pathfinder.target_position = Global.player.position


func let_off_player() -> void:
	has_hit = true
	ghostAI.hit_timer.start(hit_cooldown)
	temp += 1
	print("Hit!")
	print(temp)
