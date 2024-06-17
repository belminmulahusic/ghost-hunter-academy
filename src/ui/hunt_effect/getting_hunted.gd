extends Sprite2D

@onready var try_to_hide: Sprite2D = $TryToHide

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	try_to_hide.hide()

func _on_timer_timeout() -> void:
	try_to_hide.show()

func _on_hide_timer_timeout() -> void:
	queue_free()
