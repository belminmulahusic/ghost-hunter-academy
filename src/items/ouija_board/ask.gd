class_name OuijaAsk

extends Control
var effect : OuijaBoardEffect
var active: int
var room: Room
@onready var heading: Label = $CenterContainer/Sprite2D/Heading
@onready var ask1: Button = $VBoxContainer/Ask1
@onready var ask2: Button = $VBoxContainer/Ask2
@onready var ask3: Button = $VBoxContainer/Ask3

static var is_init:= false
static var questions: Array[Question]
static var possible_questions : Array[Question]

static func set_questions() -> void:
	possible_questions = []
	var question_age := Question.new("How old are you?",
		3.33,
		["... " + str(randi() % (150 - 90 + 1) + 90) + " Years"
		])
	var question_death_cause := Question.new("How did you die?",5,
		["A stab ... in the neck ...",
		"There were many shots ... and there I lay."])
	var question_grudge := Question.new("Do you harbor resentment?", 1.4,
		["Anyone who enters my house will feel it.",
		"You... you will come to know my suffering."])
	var question_desire := Question.new("What do you want?", 1,
		["I... want... to find peace.",
		"My suffering should stop.",
		"I will make you suffer."])
	var question_moved_on := Question.new("Why don't you move on?", 3,
		["This curse... it keeps me trapped here.",
		"I will avenge my family.",
		"The place... it keeps me trapped here."])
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
	#heading.modulate = Color(0.255, 0.180, 0.122, 1)
	#_set_active_ask(0)
	Global.items_enabled = false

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



func button_clicked(_active: int) -> void:
	Global.player_controls_enabled = true
	Global.items_enabled = true
	Global.hide_ui.emit(false)
	self.room = Global.player_room
	effect.place(_active)
	effect.answer_scene.is_placed = true
	effect.answer_scene.set_answer(questions[_active].answer)
	effect.answer_scene.item = effect.item
	Global.hud.add_child(effect.answer_scene)
	Global.hud.remove_child(self)


func _on_ask_1_pressed() -> void:
	active = 0
	button_clicked(0)

func _on_ask_2_pressed() -> void:
	active = 1
	button_clicked(1)

func _on_ask_3_pressed() -> void:
	active = 2
	button_clicked(2)


func _on_timer_timeout() -> void:
	ask1.disabled = false
	ask2.disabled = false
	ask3.disabled = false
