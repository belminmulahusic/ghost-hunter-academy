extends CharacterBody2D


const SPEED = 50.0
var direction: Vector2 = Vector2.ZERO

@onready var animation_tree: AnimationTree = $AnimationTree
@onready var animation_mode: AnimationNodeStateMachinePlayback = animation_tree.get("parameters/playback")

func _physics_process(_delta: float) -> void:

	# Get the input direction and handle the movement/deceleration.
	direction.x = Input.get_axis("move_left", "move_right")
	direction.y = Input.get_axis("move_up", "move_down")
	
	if direction:
		animation_tree.set("parameters/Run/blend_position", direction.normalized())
		animation_tree.set("parameters/Idle/blend_position", direction.normalized())
		animation_mode.travel("Run")
		velocity = direction * SPEED
	else:
		animation_mode.travel("Idle")
		velocity = velocity.move_toward(Vector2.ZERO, SPEED)

	#returns true when colliding
	@warning_ignore("return_value_discarded") move_and_slide()
