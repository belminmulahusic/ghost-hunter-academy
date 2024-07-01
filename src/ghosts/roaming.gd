class_name Roaming
extends GhostState

enum State {
	IDLE,
	WALKING
}

const ROOM_CHANGE_TIME_MIN := 300
const ROOM_CHANGE_TIME_MAX := 480

var walking_speed := 40
var ghost_ai: GhostMain = null
var ghost: GhostData
var direction := Vector2.ZERO
var ghost_current_room: Vector2
var old_position: Vector2
var state: State = State.WALKING

func set_ghost(ghost_instance: CharacterBody2D) -> void:
	ghost_ai = ghost_instance
	ghost = ghost_ai.ghost_object

func enter() -> void:
	pick_random_state()
	ghost_ai.visible = false
	ghost_ai.room_change_timer.start(randi_range(ROOM_CHANGE_TIME_MIN, ROOM_CHANGE_TIME_MAX))

func update() -> void:
	if state == State.WALKING:
		ghost_ai.velocity = direction * walking_speed

		if ghost_ai.move_and_slide():
			var current_direction := direction
			while direction.x == current_direction.x or direction.y == current_direction.y:
				change_direction()
			ghost_ai.update_animation(direction)

func exit() -> void:
	ghost_ai.room_change_timer.stop()
	ghost_ai.timer.stop()
	ghost_ai.position = Global.ghost_room.ghost_spawnpoint

func change_direction() -> void:
	direction = Vector2(randi_range(-1, 1), randi_range(-1, 1))

func change_room(room_list: Array[Vector2]) -> void:
	var random_index: int
	while ghost_current_room == old_position:
		random_index = randi_range(0, room_list.size() - 1)
		ghost_current_room = room_list[random_index]
	ghost_ai.position = ghost_current_room
	old_position = ghost_current_room

func on_room_change_timer_timeout() -> void:
	change_room(Global.ghost_spawnpoints)

func pick_random_state() -> void:
	if state == State.WALKING:
		update_state_machine("Walk", ghost_ai.walking_time)
	elif state == State.IDLE:
		update_state_machine("Idle", ghost_ai.idle_time)
		direction = Vector2.ZERO
	ghost_ai.update_animation(direction)

func update_state() -> void:
	if state == State.IDLE and direction != Vector2.ZERO:
		state = State.WALKING
	else:
		state = State.IDLE

func on_timer_timeout() -> void:
	change_direction()
	update_state()
	pick_random_state()

func update_state_machine(state_name: String, time: int) -> void:
	ghost_ai.state_machine.travel(state_name)
	ghost_ai.timer.start(time)

func drop_emf_event() -> void:
	Global.ghost_interaction.new_emf_event(ghost_ai.position, 15)
