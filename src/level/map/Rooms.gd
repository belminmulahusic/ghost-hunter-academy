extends Node2D

class_name Rooms

@onready var rooms : Node2D = $"."

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass
	
# Testfunktion
func get_spawnpoint() -> Vector2:
	return rooms.get_child(randi_range(0, rooms.get_child_count(false)-2), true).spawnpoint.position
