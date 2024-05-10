extends CharacterBody2D

enum GhostStates {IDLE, ROAMING, HUNTING}

@export var idle_time: int = 4
@export var walking_time: int = 2


@onready var animation_tree := $AnimationTree
@onready var state_machine: AnimationNodeStateMachinePlayback = animation_tree.get("parameters/playback")
@onready var timer := $State_Timer


var walking_speed := 50
var direction := Vector2.ZERO
var current_state := GhostStates.IDLE
var current_direction := direction


func _ready() -> void:
	pick_random_state()
	var script := load("res://ghosts/ghost_creator.gd")
	var instance:  GhostCreator = script.new()
	#var ghost_object : Ghost = instance.get_random_ghost()

	
func _physics_process(delta: float) -> void:
	if (current_state == GhostStates.ROAMING):
		velocity = direction * walking_speed
		move_and_slide()
		

func change_direction() -> void:
	direction = Vector2(randi_range(-1, 1), randi_range(-1, 1))
	

func pick_random_state() -> void:
	current_direction = direction
	change_direction()
	update_state()
	if (current_state == GhostStates.ROAMING):
		update_state_machine("Walk", walking_time)
	elif (current_state == GhostStates.IDLE):
		update_state_machine("Idle", idle_time)
		direction = current_direction
	update_animation()

# This function had to be isolated to simply testing
func update_state() -> void:
	if (current_state == GhostStates.IDLE && direction != Vector2.ZERO):
		current_state = GhostStates.ROAMING
	else:
		current_state = GhostStates.IDLE

	
func update_state_machine(state_name : String, time : int) -> void:
	state_machine.travel(state_name)
	timer.start(time)
	
	
func update_animation() -> void:
	if (direction != Vector2.ZERO):
		animation_tree.set("parameters/Walk/blend_position", direction)
		animation_tree.set("parameters/Idle/blend_position", direction)
		
	
func _on_timer_timeout() -> void:
	pick_random_state()
