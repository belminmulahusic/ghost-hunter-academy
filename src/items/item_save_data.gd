class_name ItemSaveData
extends BaseSaveData

## The items id.
@export var id: int

func _init(_id: int = 0, _path: String = "") -> void:
	super(_path)
	self.id = _id
