extends CharacterBody2D

class_name GhostMain

enum State {
	ROAMING,
	HUNTING
}

var state: State
var roaming_state_script: Node = null
var hunting_state_script: Node = null
var current_state_script: Node = null
var player: Node2D = null
var ghost_object: Ghost
var hitpoints := 2

@export var idle_time: int = 2
@export var walking_time: int = 4
@export var room_change_time: int

@onready var animation_tree := $AnimationTree
@onready var state_machine: AnimationNodeStateMachinePlayback = animation_tree.get("parameters/playback")
@onready var timer := $State_Timer
@onready var room_change_timer := $Room_change_timer
@onready var aggro_timer := $Aggro_Timer
@onready var hunt_timer := $Hunt_Timer
@onready var pathfinder := $AIPathFinder
@onready var los := $"Line-of-sight"
@onready var hit_timer := $Hit_Timer
@onready var last_position_timer := $Last_position_Timer

var direction := Vector2.ZERO
var ghost_current_room: Vector2
var old_position: Vector2
var ghost_aggro := 1
var new_aggro: float
var line_of_sight : bool = false

func _ready() -> void:
	var instance: GhostCreator = GhostCreator.new()
	ghost_object = instance.get_random_ghost()
	player = Global.player
	self.visible = false

	hunting_state_script = load("res://ghosts/hunting.gd").new()
	roaming_state_script = load("res://ghosts/roaming.gd").new()

	roaming_state_script.set_ghost(self)
	hunting_state_script.set_ghost(self)

	switch_state(State.ROAMING)
	aggro_timer.start(10)

func _physics_process(delta: float) -> void:
	if current_state_script:
		current_state_script.update(delta)

func switch_state(new_state: State) -> void:
	state = new_state
	if current_state_script:
		current_state_script.exit()
	match state:
		State.ROAMING:
			current_state_script = roaming_state_script
		State.HUNTING:
			current_state_script = hunting_state_script
	if current_state_script:
		current_state_script.enter()

func update_animation(direction: Vector2) -> void:
	if direction != Vector2.ZERO:
		animation_tree.set("parameters/Walk/blend_position", direction)
		animation_tree.set("parameters/Idle/blend_position", direction)
		animation_tree.set("parameters/Run/blend_position", direction)

func change_room(room_list: Array[Vector2]) -> void:
	if state == State.ROAMING:
		roaming_state_script.change_room(room_list)

func _on_aggro_timer_timeout() -> void:
	if ghost_aggro >= 50 && ghost_aggro > randi_range(0, 100):
		start_hunt()
	
	new_aggro = ghost_aggro + ghost_object.base_aggro * ghost_object.aggro_multiplier
	if new_aggro < 100:
		ghost_aggro = new_aggro

func _on_state_timer_timeout() -> void:
	roaming_state_script.on_timer_timeout()

func _on_room_change_timer_timeout() -> void:
	roaming_state_script.on_room_change_timer_timeout()

func _on_hunt_timer_timeout() -> void:
	stop_hunt()

func _on_hit_timer_timeout() -> void:
	hunting_state_script.on_hit_timer_timeout()

func _on_last_position_timer_timeout() -> void:
	hunting_state_script.on_last_position_timer_timeout()

func _on_damage_body_entered(body: Node2D) -> void:
	if body is CharacterBody2D and not hunting_state_script.has_hit and !Global.is_hiding:
		hunting_state_script.let_off_player()

func damage() -> bool:
	hitpoints -= 1
	return hitpoints <= 0
	
func interaction(is_book: bool) -> bool:
	if(ghost_aggro >= randi_range(1,100) && 2 > randi_range(0,9) && state == State.ROAMING):
		if is_book && ghost_object.is_writing:
			return true
	return false

func start_hunt() -> void:
	aggro_timer.stop()
	hunt_timer.start(randi_range(60, 120))
	switch_state(State.HUNTING)
	
func stop_hunt() -> void:
	aggro_timer.start(10)
	switch_state(State.ROAMING)
	ghost_aggro = randi_range(10, 30)
	hunt_timer.stop()
