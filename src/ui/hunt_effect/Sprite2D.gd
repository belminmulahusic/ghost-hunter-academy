extends Sprite2D

@onready var try_to_hide: Sprite2D = $TryToHide

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	var timer : Timer = Timer.new()
	timer.wait_time = 1.0
	timer.one_shot = true
	add_child(timer)
	timer.start()
	await timer.timeout
	try_to_hide.show()
	timer.wait_time = 2.0
	timer.one_shot = true
	timer.start()
	await timer.timeout
	queue_free()
