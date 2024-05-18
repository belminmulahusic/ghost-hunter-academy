extends Node2D
class_name Level

@onready var spawn: Marker2D = $Player_spawn

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	Global.player.position = spawn.position
	Global.player.show()
	
	# choose random spawn for ghost
	


