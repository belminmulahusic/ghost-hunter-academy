class_name TextOverlay
extends Control

var message_queue: Array[OverlayMessage] = []

@onready var help: Label = $OuterMargin/Background/InnerMargin/Help
@onready var hide_timer: Timer = $HideTimer


func _ready() -> void:
	Global.show_help_text.connect(_on_show_help_text)


func _on_show_help_text(message: OverlayMessage) -> void:
	message_queue.append(message)
	if hide_timer.time_left == 0:
		show_help_message(message_queue.pop_front() as OverlayMessage)


func show_help_message(message: OverlayMessage) -> void:
	help.text = message.text
	show()
	hide_timer.wait_time = message.time
	hide_timer.start()

func pause() -> void:
	hide_timer.paused = true
	Global.pause_help_pipeline.emit(true)
	hide()

func unpause() -> void:
	hide_timer.paused = false
	Global.pause_help_pipeline.emit(false)
	if hide_timer.time_left > 0:
		show()

func _on_hide_timer_timeout() -> void:
	hide()
	if not message_queue.is_empty():
		show_help_message(message_queue.pop_front() as OverlayMessage)
