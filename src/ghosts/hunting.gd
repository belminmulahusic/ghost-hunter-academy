class_name Hunting
extends GhostState

@export var hit_cooldown: float = 3
@export var base_hunting_speed : float = 55
@export var hunting_speed_mult: float = 0.01

var ghost_ai: GhostMain = null
var hunting_speed: float
var current_room: Vector2
var previous_room: Vector2
var chasing: bool
var has_hit: bool
var velocity: Vector2
var is_ghost_close: bool = false


func set_ghost(ghost_instance: CharacterBody2D) -> void:
	ghost_ai = ghost_instance
	ghost_ai.pathfinder.max_speed = hunting_speed

func enter() -> void:
	check_if_same_room()
	ghost_ai.state_machine.travel("Run")
	Global.current_level.ghost_barriers.set_collision_layer_value(2, false)
	Global.current_level.ghost_barriers.set_collision_mask_value(2, false)
	ghost_ai.pathfinder.target_position = Global.player.position
	ghost_ai.visible = true
	hunting_speed = base_hunting_speed

func update() -> void:
	var space_state := ghost_ai.get_world_2d().direct_space_state
	var physicsray_query := PhysicsRayQueryParameters2D.create(
		ghost_ai.position, Global.player.position, ghost_ai.collision_mask, [ghost_ai])
	var line_of_sight := space_state.intersect_ray(physicsray_query)
	check_ghost_distance()

	check_line_of_sight(line_of_sight.is_empty())

	var next_point: Vector2 = ghost_ai.pathfinder.get_next_path_position()
	velocity = (next_point - ghost_ai.position).normalized() * hunting_speed
	ghost_ai.velocity = velocity
	ghost_ai.move_and_slide()
	ghost_ai.update_animation(velocity.normalized())

	ghost_ai.damage_cast.target_position = (next_point - ghost_ai.position).normalized()\
			* ghost_ai.DAMAGE_RANGE

	if ghost_ai.pathfinder.is_navigation_finished():
		search_rooms()

func search_rooms() -> void:
	var random_index: int
	while current_room == previous_room:
		random_index = randi_range(0, Global.ghost_spawnpoints.size() - 1)
		current_room = Global.ghost_spawnpoints[random_index]
	ghost_ai.pathfinder.target_position = current_room
	previous_room = current_room

#Prevent the ghost from spawning in the same room as the player
func check_if_same_room() -> void:
	var other_room : Vector2 = Global.player_room.ghost_spawnpoint
	if Global.ghost_room.ghost_spawnpoint == other_room:
		while Global.ghost_room.ghost_spawnpoint == other_room:
			var random_index := randi_range(0, Global.ghost_spawnpoints.size() - 1)
			other_room = Global.ghost_spawnpoints[random_index]
		ghost_ai.position = other_room


func exit() -> void:
	ghost_ai.hunt_timer.stop()
	Global.current_level.ghost_barriers.set_collision_layer_value(2, true)
	Global.current_level.ghost_barriers.set_collision_mask_value(2, true)
	ghost_ai.line_of_sight = false
	if is_ghost_close:
		stop_proximity_indicator()

func on_hit_timer_timeout() -> void:
	ghost_ai.hit_timer.stop()
	has_hit = false

func on_last_position_timer_timeout() -> void:
	ghost_ai.last_position_timer.stop()
	if not has_hit and !Global.is_hiding:
		ghost_ai.pathfinder.target_position = Global.player.position

func let_off_player() -> void:
	has_hit = true
	ghost_ai.hit_timer.start(hit_cooldown)

func check_ghost_distance() -> void:
	var distance_to_ghost := Global.player.global_position.distance_to(ghost_ai.global_position)
	if distance_to_ghost <= 175 && distance_to_ghost >= 75:
		var direction : Vector2 = (ghost_ai.global_position - Global.player.global_position)
		Global.hud.show_proximity_indicator(direction.angle())
		is_ghost_close = true
	else:
		Global.hud.hide_proximity_indicator()

	if distance_to_ghost <= 150:
		is_ghost_close = true
		Global.hud.play_pulse_anim()
		if !Global.sound.heartbeat_player.playing:
			Global.sound.heartbeat_player.play()

	else:
		Global.hud.stop_pulse_anim()
		Global.sound.heartbeat_player.stop()
		if distance_to_ghost > 175:
			is_ghost_close = false


func stop_proximity_indicator() -> void:
	Global.hud.stop_pulse_anim()
	Global.sound.heartbeat_player.stop()
	Global.hud.hide_proximity_indicator()


func check_line_of_sight(line_of_sight: bool) -> void:
	if line_of_sight and !has_hit and !Global.is_hiding:
		hunting_speed += hunting_speed_mult
		ghost_ai.line_of_sight = true
		chasing = true
		ghost_ai.pathfinder.target_position = Global.player.position
	else:
		ghost_ai.line_of_sight = false
		if chasing and not has_hit:
			chasing = false
			ghost_ai.last_position_timer.start(0.5)
