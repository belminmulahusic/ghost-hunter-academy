class_name StatsSaveData
extends BaseSaveData

@export var entries: Dictionary

func _init(_id: int = 0, _path: String = "", _entries: Dictionary = {}) -> void:
	super(_id, _path)
	self.entries = _entries
