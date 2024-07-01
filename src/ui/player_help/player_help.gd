extends Control

signal closed

var current_help_index := 0

var buttons: Array[Button]
var content: Array[Control]

@onready var close: TextureButton = $PanelBackground/Close

@onready var ghost_sprite: AnimatedSprite2D = %GhostSprite
@onready var ghost_box: Control = %GhostBox

@onready var goals_topic: Button = %GoalsTopic
@onready var phone_topic: Button = %PhoneTopic
@onready var backpack_topic: Button = %BackpackTopic
@onready var emf_topic: Button = %EMFTopic
@onready var thermometer_topic: Button = %ThermometerTopic
@onready var ghost_aggro_topic: Button = %GhostAggroTopic
@onready var hiding_topic: Button = %HidingTopic
@onready var exorcism_topic: Button = %ExorcismTopic

@onready var goals_content: Control = %GoalsContent
@onready var phone_content: Control = %PhoneContent
@onready var backpack_content: Control = %BackpackContent
@onready var emf_content: Control = %EMFContent
@onready var themometer_content: Control = %ThemometerContent
@onready var ghost_content: Control = %GhostContent
@onready var hiding_content: Control = %HidingContent
@onready var exorcism_content: Control = %ExorcismContent

func _ready() -> void:
	content.append(goals_content)
	content.append(phone_content)
	content.append(backpack_content)
	content.append(emf_content)
	content.append(themometer_content)
	content.append(ghost_content)
	content.append(hiding_content)
	content.append(exorcism_content)

	buttons.append(goals_topic)
	buttons.append(phone_topic)
	buttons.append(backpack_topic)
	buttons.append(emf_topic)
	buttons.append(thermometer_topic)
	buttons.append(ghost_aggro_topic)
	buttons.append(hiding_topic)
	buttons.append(exorcism_topic)



func _input(event: InputEvent) -> void:
	if event.is_action_pressed("open_help"):
		get_tree().paused = false
		closed.emit()


func show_content(index: int) -> void:
	content[current_help_index].hide()
	current_help_index = index
	content[index].show()


func _on_ghost_box_draw() -> void:
	if ghost_sprite:
		ghost_sprite.global_position.x = ghost_box.global_position.x + (ghost_box.size.x / 2)
		ghost_sprite.global_position.y = ghost_box.global_position.y + (ghost_box.size.y / 3)


func _on_close_pressed() -> void:
	get_tree().paused = false
	closed.emit()


func _on_goals_topic_pressed() -> void:
	show_content(0)


func _on_phone_topic_pressed() -> void:
	show_content(1)


func _on_backpack_topic_pressed() -> void:
	show_content(2)


func _on_emf_topic_pressed() -> void:
	show_content(3)


func _on_thermometer_topic_pressed() -> void:
	show_content(4)


func _on_ghost_aggro_topic_pressed() -> void:
	show_content(5)


func _on_hiding_topic_pressed() -> void:
	show_content(6)


func _on_exorcism_topic_pressed() -> void:
	show_content(7)


func _on_visibility_changed() -> void:
	if visible and buttons.size() > 0:
		buttons[current_help_index].grab_focus()
