class_name Answer

extends Control
var label_text: String = "N/A"
var item: Item
var is_placed: bool = false
var is_timer_started: bool = false
var timer: float = 0
@onready var label: Label = $Label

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
		is_timer_started = true
		self.show()

func _process(delta: float) -> void:
	if(is_timer_started):
		timer += delta
		if(timer >= 5):
			is_timer_started = false
			timer = 0
			self.hide()

