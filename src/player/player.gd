class_name PlayerCharacter
extends CharacterBody2D

class_name Player

const SPEED = 60.0
var direction: Vector2 = Vector2.ZERO

@onready var animation_tree: AnimationTree = $AnimationTree
@onready var animation_mode: AnimationNodeStateMachinePlayback = animation_tree.get("parameters/playback")
@onready var flashlight : PointLight2D = $PointLight2D

func _physics_process(_delta: float) -> void:
	# Get the input direction and handle the movement/deceleration.
	direction = Input.get_vector("move_left", "move_right", "move_up", "move_down")
	
	if direction:
		animation_tree.set("parameters/Run/blend_position", direction.normalized())
		animation_tree.set("parameters/Idle/blend_position", direction.normalized())
		animation_mode.travel("Run")
		velocity = direction * SPEED
	else:
		animation_mode.travel("Idle")
		velocity = velocity.move_toward(Vector2.ZERO, SPEED)
		
	if Global.is_flashlight_on:
		flashlight.texture_scale = 0.5
	else:
		flashlight.texture_scale = 0.2
		

	#returns true when colliding
	@warning_ignore("return_value_discarded") move_and_slide()

	
