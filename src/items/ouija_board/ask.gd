class_name OuijaAsk

extends Control

@onready var heading: Label = $Sprite2D/Heading
@onready var ask1: Label = $Sprite2D/Ask1
@onready var ask2: Label = $Sprite2D/Ask2
@onready var ask3: Label = $Sprite2D/Ask3
var effect : OuijaBoardEffect
var active: int
var room: Room
static var asks: Array[Question]

# Called when the node enters the scene tree for the first time.
func _ready() -> void :
	asks = [Question.new(), Question.new(), Question.new()]
	# Add coustom Answers here :
	match Global.ghost.ghost_object:
		"Demon":
			# Set Questions
			ask1.text = "Wer bist do ?" 
			ask2.text = "Wie groß bist du ?" 
			ask3.text = "Bist du ein Mann ?"
			# Set Labels
			asks[0].label = ask1
			asks[1].label = ask2
			asks[2].label = ask3
			# Set Answers
			asks[0].answer = "Ich bin der Demon"
			asks[1].answer = "Ich bin 180 cm"
			asks[2].answer = "Männlich"
			# Set Aggro Increas
			asks[0].increas_aggro = 100
			asks[1].increas_aggro = 22
			asks[2].increas_aggro = 35
		_:
			# Set Questions
			ask1.text = "Wie alt bist du ?" 
			ask2.text = "Wie groß bist du ?" 
			ask3.text = "Bist du ein Mann ?" 
			# Set Labels
			asks[0].label = ask1
			asks[1].label = ask2
			asks[2].label = ask3
			# Set Answers
			asks[0].answer = "Ich bin 300 jahre alt"
			asks[1].answer = "Ich bin 180 cm"
			asks[2].answer = "Männlich"
			# Set Aggro Increas
			asks[0].increas_aggro = 16
			asks[1].increas_aggro = 32
			asks[2].increas_aggro = 27
			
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
		effect.answer_scene.set_answer(asks[active].answer)
		effect.answer_scene.item = effect.item
		Global.hud.add_child(effect.answer_scene)
		if Global.ghost.ghost_aggro + asks[active].increas_aggro < 100:
			Global.ghost.ghost_aggro += asks[active].increas_aggro
		else:
			Global.ghost.ghost_aggro = 100
		Global.hud.remove_child(self)
