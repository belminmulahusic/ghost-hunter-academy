class_name OuijaAsk

extends Control
var effect : OuijaBoardEffect
var active: int
var room: Room
@onready var heading: Label = $Sprite2D/Heading
@onready var ask1: Label = $Sprite2D/Ask1
@onready var ask2: Label = $Sprite2D/Ask2
@onready var ask3: Label = $Sprite2D/Ask3

static var is_init:= false
static var questions: Array[Question]
static var possible_questions : Array[Question]

static func set_questions() -> void:
	var question_age := Question.new("Wie alt bist du ?",
		13,
		["... " + str(randi() % (150 - 90 + 1) + 90) + " Jahre"
		])
	var question_death_cause := Question.new("Wie bist du gestorben ?",24,
		["Ein Stich ... in den nacken ...",
		"Es vielen Schüsse ... und da lag ich"])
	var question_grudge := Question.new("Hegst du einen Groll ?", 10,
		["Jeder der in mien Haus kommt wird ihn spüre",
		"Du ... du wirst mein leid kennen lernen"])
	var question_desire := Question.new("Was willst du ?", 17,
		["Ich ... will ... Frieden finden",
		"Mein leiden soll aufhören",
		"Ich werde dich leiden lassen"])
	var question_moved_on := Question.new("Wieso ziehst du nicht Weiter?", 13,
		["Dieser Fluch ... er hält mich hier fest",
		"Ich werde meine Familie rechen",
		"Der Ort ... er hält mich hier fest",])
	possible_questions.append(question_age)
	possible_questions.append(question_death_cause)
	possible_questions.append(question_grudge)
	possible_questions.append(question_desire)
	possible_questions.append(question_moved_on)
	questions = get_random_items(possible_questions, 3)

# Called when the node enters the scene tree for the first time.
func _ready() -> void :
	# Set Labels
	questions[0].label = ask1
	questions[1].label = ask2
	questions[2].label = ask3
	questions[0].label.text = questions[0].question
	questions[1].label.text = questions[1].question
	questions[2].label.text = questions[2].question
	heading.modulate = Color(0.255, 0.180, 0.122, 1)
	_set_active_ask(0)
	Global.hud.is_hotbar_active = false

static func get_random_items(array: Array[Question], count: int) -> Array[Question]:
	randomize()
	var array_copy: Array[Question] = array.duplicate()
	var random_items: Array[Question] = []

	# Get random items
	for i in range(count):
		if array_copy.size() == 0:
			break
		var random_index := randi() % array_copy.size()
		random_items.append(array_copy[random_index])
		array_copy.remove_at(random_index)
	return random_items

func _set_active_ask(n: int) -> void :
	questions[0].label.modulate = Color(0.255, 0.180, 0.122, 1)
	questions[1].label.modulate = Color(0.255, 0.180, 0.122, 1)
	questions[2].label.modulate = Color(0.255, 0.180, 0.122, 1)
	questions[n%3].label.modulate =  Color(1, 1, 0, 1)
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
		effect.answer_scene.is_placed = true
		effect.answer_scene.set_answer(questions[active].answer)
		effect.answer_scene.item = effect.item
		Global.hud.add_child(effect.answer_scene)
		if Global.ghost.ghost_aggro + questions[active].increas_aggro < 100:
			Global.ghost.ghost_aggro += questions[active].increas_aggro
		else:
			Global.ghost.ghost_aggro = 100
		Global.hud.remove_child(self)
