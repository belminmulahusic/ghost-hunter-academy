class_name GhostInteraction
extends Node2D

@onready var emf_events := []
@onready var closest_emf: EMFEvent

func _ready() -> void:
	Global.ghost_interaction = self

func new_emf_event(pos: Vector2, emf_level: int) -> void:
	var emf_event := EMFEvent.new(pos, emf_level)
	add_child(emf_event)
	emf_events.append(emf_event)

func emitted_emf_signal() -> int:
	if emf_events.is_empty():
		return -1

	for event: EMFEvent in emf_events:
		if closest_emf == null:
			closest_emf = event
		else:
			if event.position.distance_to(Global.player.position) < (
				closest_emf.position.distance_to(Global.player.position)
				): 
					closest_emf = event

	Global.sound.play_emf_sound(closest_emf.level)
	return closest_emf.level

func remove_emf_event(id: int) -> void:
	for emf_event: EMFEvent in emf_events:
		if(id == emf_event.id):
			emf_events.pop_front()
