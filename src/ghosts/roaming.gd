extends Node

enum State {
	IDLE,
	WALKING
}

var ghostAI: CharacterBody2D = null
var ghost: Ghost

var walking_speed := 40
var direction := Vector2.ZERO
var ghost_current_room: Vector2
var old_position: Vector2
var state: State = State.WALKING

func set_ghost(ghost_instance: CharacterBody2D) -> void:
	ghostAI = ghost_instance
	ghost = ghostAI.ghost_object

func enter() -> void:
	# Initialization code for roaming state
	pick_random_state()
	ghostAI.room_change_timer.start(randi_range(30, 90))

func update(delta: float) -> void:
	if (state == State.WALKING):
		ghostAI.velocity = direction * walking_speed
		
		if (ghostAI.move_and_slide()):
			var current_direction := direction
			while (direction.x == current_direction.x || direction.y == current_direction.y):
				change_direction()
			ghostAI.update_animation(direction)

func exit() -> void:
	# Cleanup code for roaming state
	ghostAI.room_change_timer.stop()
	ghostAI.timer.stop()
	ghostAI.position = Global.ghost_room.ghost_spawnpoint

func change_direction() -> void:
	direction = Vector2(randi_range(-1, 1), randi_range(-1, 1))

func change_room(room_list: Array) -> void:
	var random_index: int
	while ghost_current_room == old_position:
		random_index = randi_range(0, room_list.size() - 1)
		ghost_current_room = room_list[random_index]
	ghostAI.position = ghost_current_room
	old_position = ghost_current_room

func on_room_change_timer_timeout() -> void:
	change_room(Global.ghost_spawnpoints)

func pick_random_state() -> void:
	if (state == State.WALKING):
		update_state_machine("Walk", ghostAI.walking_time)
	elif (state == State.IDLE):
		update_state_machine("Idle", ghostAI.idle_time)
		direction = Vector2.ZERO
	ghostAI.update_animation(direction)

func update_state() -> void:
	if (state == State.IDLE && direction != Vector2.ZERO):
		state = State.WALKING
	else:
		state = State.IDLE

func on_timer_timeout() -> void:
	var current_direction := direction
	change_direction()
	update_state()
	pick_random_state()

func update_state_machine(state_name: String, time: int) -> void:
	ghostAI.state_machine.travel(state_name)
	ghostAI.timer.start(time)
