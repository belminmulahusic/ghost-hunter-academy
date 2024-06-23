class_name AcademyPointsSaveData
extends BaseSaveData

@export var value: int

func _init(_id: int = 0, _path: String = "", _value: int = 0) -> void:
	super(_id, _path)
	self.value = _value
