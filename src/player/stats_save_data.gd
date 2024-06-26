class_name StatsSaveData
extends BaseSaveData

@export var entries: Dictionary

func _init(_path: String = "", _entries: Dictionary = {}) -> void:
	super(_path)
	self.entries = _entries
