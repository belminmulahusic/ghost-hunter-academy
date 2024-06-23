class_name AcademyPoints
extends Node

@export var value: float


func add(_value: float) -> bool:
	if value + _value >= 0:
		value += _value
		Global.academy_points_updated.emit()
		return true
	return false

func sub(_value: float) -> bool:
	return add(-_value)

func on_save(data: Array[BaseSaveData]) -> void:
	data.append(AcademyPointsSaveData.new(0, get_path(), value))


func on_load(data: BaseSaveData) -> void:
	var ap_data := data as AcademyPointsSaveData
	value = ap_data.value
