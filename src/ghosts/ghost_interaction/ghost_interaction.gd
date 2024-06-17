class_name GhostInteraction
extends Node2D

@onready var emf_events := []
@onready var closest_emf: EMFEvent


func _ready() -> void:
	Global.ghost_interaction = self


func new_emf_event(pos: Vector2, duration: float = 15) -> void:
	var emf_level : int
	if Global.ghost.ghost_object.is_emf5:
		emf_level = 5
	else:
		emf_level = 4
	var emf_event := EMFEvent.new(pos, emf_level, duration)
	add_child(emf_event)
	emf_events.append(emf_event)


func get_emf_signal() -> int:
	var emf_event := get_closest_emf_event()
	if emf_event == null:
		return -1

	var distance_to_player: float = emf_event.position.distance_to(Global.player.position)
	var emf_level : int

	if distance_to_player < 25 and emf_event.level == 5:
		emf_level = 5
	elif distance_to_player < 50 and emf_event.level > 3:
		emf_level = 4
	elif distance_to_player < 75 and emf_event.level > 2:
		emf_level = 3
	elif distance_to_player < 100:
		emf_level = 2
	elif distance_to_player < 150:
		emf_level = 1
	elif distance_to_player > 150:
		emf_level = 0

	Global.sound.play_emf_sound(emf_level)
	return emf_level


func get_closest_emf_event() -> EMFEvent:
	if emf_events.is_empty():
		return null

	for event: EMFEvent in emf_events:
		if closest_emf == null:
			closest_emf = event
		else:
			if event.position.distance_to(Global.player.position) < (
				closest_emf.position.distance_to(Global.player.position)
				):
					closest_emf = event
	return closest_emf


func remove_emf_event(event: EMFEvent) -> void:
	emf_events.erase(event)
	event.queue_free()
