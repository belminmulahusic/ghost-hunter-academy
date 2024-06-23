class_name BaseSaveData
extends Resource

@export var id: int
@export var scene_path: String

func _init(_id: int = 0, _scene_path: String = "") -> void:
	self.id = _id
	self.scene_path = _scene_path
