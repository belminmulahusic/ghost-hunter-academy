extends CharacterBody2D

enum GhostStates {IDLE, ROAMING, HUNTING}

@export var idle_time: int = 2
@export var walking_time: int = 4
@export var room_change_time : int = 20


@onready var animation_tree := $AnimationTree
@onready var state_machine: AnimationNodeStateMachinePlayback = animation_tree.get("parameters/playback")
@onready var timer := $State_Timer
@onready var room_change_timer := $Room_change_timer



var walking_speed := 50
var direction := Vector2.ZERO
var current_state := GhostStates.IDLE
var current_direction := direction
var ghost_object : Ghost
var ghost_spawned := false
var ghost_current_room : Vector2



func _ready() -> void:
	print("ghost")
	pick_random_state()
	var script := load("res://ghosts/ghost_creator.gd")
	var instance:  GhostCreator = script.new()
	ghost_object = instance.get_random_ghost()
	change_room()
	ghost_current_room = position

	
func _physics_process(delta: float) -> void:
	if (Global.map_loaded && !ghost_spawned):
		print("test")
		change_room()
		Global.ghost.show()
		ghost_spawned = true
	
	if (current_state == GhostStates.ROAMING):
		velocity = direction * walking_speed
		
		if (move_and_slide()):
			current_direction = direction
			while(direction.x == current_direction.x || direction.y == current_direction.y):
				change_direction()
			update_animation()
		

func change_direction() -> void:
	direction = Vector2(randi_range(-1, 1), randi_range(-1, 1))
	

func pick_random_state() -> void:
	if (current_state == GhostStates.ROAMING):
		update_state_machine("Walk", walking_time)
	elif (current_state == GhostStates.IDLE):
		update_state_machine("Idle", idle_time)
		direction = current_direction
	update_animation()

# This function had to be isolated to simplify testing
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
		


func change_room() -> void:
	var old_position : Vector2
	var random_index : int
	
	while ghost_current_room == old_position:
		random_index  = randi_range(0, Global.ghost_spawnpoints.size()-1)
		ghost_current_room = Global.ghost_spawnpoints[random_index]
	self.position = ghost_current_room
	ghost_current_room = ghost_current_room


func _on_room_change_timer_timeout() -> void:
	change_room()
	room_change_timer.start(room_change_time)

func _on_timer_timeout() -> void:
	current_direction = direction
	change_direction()
	update_state()
	pick_random_state()
