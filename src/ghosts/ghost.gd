extends CharacterBody2D

enum GHOST_STATES {IDLE, ROAMING, HUNTING}

@export var idle_time: int = 4
@export var walking_time: int = 2

@onready var animation_tree: AnimationTree = $AnimationTree
@onready var state_machine: AnimationNodeStateMachinePlayback = animation_tree.get("parameters/playback")
@onready var timer: Timer = $State_Timer

var walking_speed: int = 40
var direction: Vector2 = Vector2.ZERO
var current_state: GHOST_STATES = GHOST_STATES.IDLE


func _ready() -> void:
	pick_random_state()
	
func _physics_process(delta: float) -> void:
	if (current_state == GHOST_STATES.ROAMING):
		velocity = direction * walking_speed
		move_and_slide()
		

func pick_random_state() -> void:
	if (current_state == GHOST_STATES.IDLE):
		direction = Vector2(randi_range(-1, 1), randi_range(-1, 1))
		if (direction == Vector2.ZERO):
			state_machine.travel("Idle")
			current_state = GHOST_STATES.IDLE
			timer.start(idle_time)
		else:
			state_machine.travel("Walk")
			current_state = GHOST_STATES.ROAMING
			timer.start(walking_time)
	elif (current_state == GHOST_STATES.ROAMING):
		state_machine.travel("Idle")
		current_state = GHOST_STATES.IDLE
		timer.start(idle_time)
	update_animation()
	
func update_animation() -> void:
	if (direction != Vector2.ZERO):
		animation_tree.set("parameters/Walk/blend_position", direction)
		animation_tree.set("parameters/Idle/blend_position", direction)
		
func _on_timer_timeout() -> void:
	pick_random_state()
