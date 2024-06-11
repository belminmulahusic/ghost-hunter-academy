extends Control

class_name Answer
@onready var label: Label = $Label
var label_text: String = "N/A"
var item: Item

func _ready() -> void:
	label.text = label_text
	self.hide()
	pass

func set_answer(_answer: String) -> void:
	label_text = _answer
	if label != null:
		label.text = label_text

func _process(delta: float) -> void:
	pass
