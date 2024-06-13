extends Sprite2D

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	var timer : Timer = Timer.new()
	timer.wait_time = 3.0
	timer.one_shot = true
	add_child(timer)
	timer.start()
	await timer.timeout
	queue_free()
