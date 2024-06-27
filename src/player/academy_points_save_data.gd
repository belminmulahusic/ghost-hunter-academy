class_name AcademyPointsSaveData
extends BaseSaveData

@export var value: int

func _init(_path: String = "", _value: int = 0) -> void:
	super(_path)
	self.value = _value
