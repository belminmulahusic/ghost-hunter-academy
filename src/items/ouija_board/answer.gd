class_name Answer

extends Control
var label_text: String = "N/A"
var item: Item
@onready var label: Label = $Label
var is_placed: bool = false
var timer : Timer = Timer.new()

func _ready() -> void:
	label.text = label_text
	self.hide()

func set_answer(_answer: String) -> void:
	label_text = _answer
	if label != null:
		label.text = label_text

func make_invisible() -> void:
	if is_placed:
		is_placed = false
		
		self.show()
		timer.wait_time = 3.0
		timer.start()
		timer.connect("timeout",self.hid)

func hid() -> void:
	print("hiding")

