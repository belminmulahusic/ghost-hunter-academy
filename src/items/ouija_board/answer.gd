extends Control

class_name Answer
@onready var lable: Label = $Label
func _ready() -> void:
	lable.text = "Test"
	pass

func set_answer(_answer: String) -> void:
	lable.text = _answer

func _process(delta: float) -> void:
	pass
