extends CharacterBody2D


const SPEED = 150.0
var direction: Vector2 = Vector2.ZERO
var last_direction: Vector2 = Vector2.ZERO

#
@onready var player_animations: AnimationPlayer = $PlayerAnimations

func _physics_process(delta: float) -> void:

	# Get the input direction and handle the movement/deceleration.
	direction.x = Input.get_axis("move_left", "move_right")
	direction.y = Input.get_axis("move_up", "move_down")
	
	$VBoxContainer/UpDownAxis.text = "U/D: %s" % str(last_direction.x)
	$VBoxContainer/LeftRightAxis.text = "L/R: %s" % str(last_direction.y)
	
	if direction:
		velocity = direction * SPEED
		if direction.x < 0:
			player_animations.play("run_left")
		elif direction.x > 0:
			player_animations.play("run_right")
		elif direction.y < 0:
			player_animations.play("run_back")
		elif direction.y > 0:
			player_animations.play("run_front")
		last_direction = direction
	else:
		if last_direction.x < 0:
			player_animations.play("idle_left")
		elif last_direction.x > 0:
			player_animations.play("idle_right")
		elif last_direction.y < 0:
			player_animations.play("idle_back")
		else:
			player_animations.play("idle_front")
		velocity = velocity.move_toward(Vector2.ZERO, SPEED)

	move_and_slide()
