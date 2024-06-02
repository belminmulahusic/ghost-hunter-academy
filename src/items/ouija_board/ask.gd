extends Control
@onready var heading: Label = $Sprite2D/Heading
@onready var ask1: Label = $Sprite2D/Ask1
@onready var ask2: Label = $Sprite2D/Ask2
@onready var ask3: Label = $Sprite2D/Ask3
var active: int
var asks: Array[Label]
# Called when the node enters the scene tree for the first time.
func _ready() -> void :
	asks = [ask1, ask2, ask3]  # Initialize the array in _ready
	heading.modulate = Color(0.255, 0.180, 0.122, 1)
	_set_active_ask(0)

func _set_active_ask(n: int) -> void : 
	asks[0].modulate = Color(0.255, 0.180, 0.122, 1)
	asks[1].modulate = Color(0.255, 0.180, 0.122, 1)
	asks[2].modulate = Color(0.255, 0.180, 0.122, 1)
	asks[n%3].modulate =  Color(1, 1, 0, 1)
	active = n%3

func _input(event: InputEvent) -> void:
	if event.is_action_pressed("next_ask"):
		_set_active_ask(active+1)
	if event.is_action_pressed("prev_ask"):
		_set_active_ask(active-1)
	if event.is_action_pressed("use_item"):
		Global.hud.remove_child(self)

