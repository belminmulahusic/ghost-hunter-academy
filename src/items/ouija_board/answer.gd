class_name Answer

extends Control
var label_text: String = "N/A"
var item: Item
var is_placed: bool = false
@onready var label: Label = $Label
@onready var timer: Timer = $Timer

func _ready() -> void:
	label.text = label_text
	self.hide()

func set_answer(_answer: String) -> void:
	label_text = _answer
	if label != null:
		label.text = label_text

func make_visible() -> void:
	if is_placed:
		is_placed = false
		timer.start()
		self.show()

func _on_timer_timeout() -> void:
	self.hide()
