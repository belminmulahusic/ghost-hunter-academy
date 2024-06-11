class_name Answer

extends Control
var label_text: String = "N/A"
var item: Item
@onready var label: Label = $Label



func _ready() -> void:
	label.text = label_text
	self.hide()


func set_answer(_answer: String) -> void:
	label_text = _answer
	if label != null:
		label.text = label_text
