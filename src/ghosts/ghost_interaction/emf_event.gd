class_name EMFEvent
extends Node

var position: Vector2
var level: int
var emf_timer: Timer
var id := 0

func _init(pos: Vector2, lvl: int) -> void:
	self.position = pos
	self.level = lvl
	self.id = id
	id += 1
	
	emf_timer = Timer.new()
	emf_timer.wait_time = 15
	emf_timer.one_shot = true
	emf_timer.timeout.connect(_on_emf_timer_timeout)
	Global.ghost_interaction.add_child(emf_timer)
	emf_timer.start()

func _on_emf_timer_timeout() -> void:
	Global.ghost_interaction.remove_emf_event(self.id)
	emf_timer.queue_free()
	queue_free()
