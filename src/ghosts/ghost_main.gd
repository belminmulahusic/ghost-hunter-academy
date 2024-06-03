class_name GhostMain
extends CharacterBody2D

enum GhostStates { IDLE, ROAMING, HUNTING }

const DAMAGE_RANGE: float = 25.0
const DAMAGE_COOLDOWN: float = 3.0

@export var idle_time: int = 2
@export var walking_time: int = 4
@export var room_change_time: int

var damage_amount: int = 1

var walking_speed := 40
var direction := Vector2.ZERO
var current_state := GhostStates.IDLE
var current_direction := direction
var ghost_object: Ghost
var ghost_spawned := false
var ghost_current_room: Vector2
var old_position: Vector2
var ghost_aggro := 1
var new_aggro: float
var hitpoints := 2

@onready var animation_tree := $AnimationTree
@onready
var state_machine: AnimationNodeStateMachinePlayback = animation_tree.get("parameters/playback")
@onready var timer: Timer = $State_Timer
@onready var room_change_timer: Timer = $Room_change_timer
@onready var aggro_timer: Timer = $Aggro_Timer


func _ready() -> void:
	pick_random_state()
	var instance: GhostCreator = GhostCreator.new()
	ghost_object = instance.get_random_ghost()
	room_change_timer.start(randi_range(90, 180))
	aggro_timer.start(1)


func _physics_process(_delta: float) -> void:
	$DamageCast.target_position = direction.normalized() * DAMAGE_RANGE
	if $DamageCast.is_colliding()\
			&& $DamageCast.get_collider() is PlayerCharacter\
			&& $DamageCooldown.is_stopped():
		var player: PlayerCharacter = $DamageCast.get_collider()
		$DamageCooldown.start(DAMAGE_COOLDOWN)
		if await player.damage(damage_amount):
			pass #end hunt
	if current_state == GhostStates.ROAMING:
		velocity = direction * walking_speed
		if move_and_slide():
			current_direction = direction
			while direction.x == current_direction.x || direction.y == current_direction.y:
				change_direction()
			update_animation()


func change_direction() -> void:
	direction = Vector2(randi_range(-1, 1), randi_range(-1, 1))


func pick_random_state() -> void:
	if current_state == GhostStates.ROAMING:
		update_state_machine("Walk", walking_time)
	elif current_state == GhostStates.IDLE:
		update_state_machine("Idle", idle_time)
		direction = current_direction
	update_animation()


# This function had to be isolated to simplify testing
func update_state() -> void:
	if current_state == GhostStates.IDLE && direction != Vector2.ZERO:
		current_state = GhostStates.ROAMING
	else:
		current_state = GhostStates.IDLE


func update_state_machine(state_name: String, time: int) -> void:
	state_machine.travel(state_name)
	timer.start(time)


func update_animation() -> void:
	if direction != Vector2.ZERO:
		animation_tree.set("parameters/Walk/blend_position", direction)
		animation_tree.set("parameters/Idle/blend_position", direction)


func change_room(room_list: Array) -> void:
	var random_index: int
	while ghost_current_room == old_position:
		random_index = randi_range(0, room_list.size() - 1)
		ghost_current_room = room_list[random_index]
	self.position = ghost_current_room
	old_position = ghost_current_room


func _on_room_change_timer_timeout() -> void:
	print("Changing room")
	change_room(Global.ghost_spawnpoints)
	room_change_timer.start(randi_range(90, 180))


func _on_timer_timeout() -> void:
	current_direction = direction
	change_direction()
	update_state()
	pick_random_state()


func _on_aggro_timer_timeout() -> void:
	new_aggro = ghost_aggro + ghost_object.base_aggro * ghost_object.aggro_multiplier
	if new_aggro < 100:
		ghost_aggro = new_aggro as int


func interaction(is_book: bool) -> bool:
	if ghost_aggro >= randi_range(1, 100) && 2 > randi_range(0, 9):
		if is_book && ghost_object.is_writing:
			return true
	return false


# removes one hitpoint and returns true if ghost has no hitpoints left
func damage() -> bool:
	hitpoints -= 1
	return hitpoints <= 0
