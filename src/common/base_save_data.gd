class_name BaseSaveData
extends Resource

@export var scene_group: String

func _init(_scene_group: String = "") -> void:
	self.scene_group = _scene_group
