class_name EMFEvent
extends Node

var emf_timer_duration := 15
var position: Vector2
var level: int
var emf_timer: Timer

func _init(pos: Vector2, lvl: int) -> void:
	self.position = pos
	if lvl == 5:
		if randi_range(0, 100) < 50:
			lvl = 4
	self.level = lvl

	emf_timer = Timer.new()
	emf_timer.wait_time = emf_timer_duration
	emf_timer.one_shot = true
	emf_timer.timeout.connect(_on_emf_timer_timeout)
	Global.ghost_interaction.add_child(emf_timer)
	emf_timer.start()

func _on_emf_timer_timeout() -> void:
	Global.ghost_interaction.remove_emf_event()
	queue_free()
