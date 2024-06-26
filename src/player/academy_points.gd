class_name AcademyPoints
extends Node

@export var value: int

func add(_value: int) -> bool:
	if _value > 0:
		Global.academy_points_added.emit(_value)
	if value + _value >= 0:
		value += _value
		Global.academy_points_updated.emit()
		return true
	return false

func sub(_value: int) -> bool:
	return add(-_value)

func on_save(data: Array[BaseSaveData]) -> void:
	data.append(AcademyPointsSaveData.new(0, get_groups().front() as String, value))


func on_load(data: BaseSaveData) -> void:
	var ap_data := data as AcademyPointsSaveData
	value = ap_data.value
