extends Control

var message_queue: Array[HelpMessage] = []

@onready var help: Label = $OuterMargin/Background/InnerMargin/Help
@onready var hide_timer: Timer = $HideTimer


func _ready() -> void:
	Global.show_help_text.connect(_on_show_help_text)


func _on_show_help_text(message: HelpMessage) -> void:
	message_queue.append(message)
	if hide_timer.time_left == 0:
		show_help_message(message_queue.pop_front() as HelpMessage)


func show_help_message(message: HelpMessage) -> void:
	help.text = message.text
	show()
	hide_timer.wait_time = message.time
	hide_timer.start()


func _on_hide_timer_timeout() -> void:
	hide()
	if not message_queue.is_empty():
		show_help_message(message_queue.pop_front() as HelpMessage)
