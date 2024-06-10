class_name OuijaAsk

extends Control

@onready var heading: Label = $Sprite2D/Heading
@onready var ask1: Label = $Sprite2D/Ask1
@onready var ask2: Label = $Sprite2D/Ask2
@onready var ask3: Label = $Sprite2D/Ask3
var effect : OuijaBoardEffect
var active: int
var room: Room
var asks: Array[Question]

# Called when the node enters the scene tree for the first time.
func _ready() -> void :
	
	asks = [Question.new(), Question.new(), Question.new()]
	asks[0].label = ask1
	asks[1].label = ask2
	asks[2].label = ask3
	asks[0].increas_aggro = 3
	heading.modulate = Color(0.255, 0.180, 0.122, 1)
	_set_active_ask(0)
	Global.hud.is_hotbar_active = false

func _set_active_ask(n: int) -> void : 
	asks[0].label.modulate = Color(0.255, 0.180, 0.122, 1)
	asks[1].label.modulate = Color(0.255, 0.180, 0.122, 1)
	asks[2].label.modulate = Color(0.255, 0.180, 0.122, 1)
	asks[n%3].label.modulate =  Color(1, 1, 0, 1)
	active = n%3
	

func _input(event: InputEvent) -> void:
	if event.is_action_pressed("item_next"):
		_set_active_ask(active+1)
	if event.is_action_pressed("item_prev"):
		_set_active_ask(active-1)
	if event.is_action_pressed("use_item"):
		Global.hud.is_hotbar_active = true
		self.room = Global.player_room
		effect.place(active)
		Global.hud.add_child(effect.answer_scene)
		if Global.ghost.ghost_aggro + asks[active].increas_aggro < 100:
			Global.ghost.ghost_aggro += asks[active].increas_aggro
		else:
			Global.ghost.ghost_aggro = 100
		Global.hud.remove_child(self)

class Question:
	var label : Label
	var answer : String
	var increas_aggro := 0
