extends Control

@onready var help: Label = $OuterMargin/Background/InnerMargin/Help
@onready var hide_timer: Timer = $HideTimer


func _ready() -> void:
	Global.show_help_text.connect(_on_show_help_text)


func _on_show_help_text(text: String, time: float) -> void:
	help.text = text
	show()
	hide_timer.wait_time = time
	hide_timer.start()


func _on_hide_timer_timeout() -> void:
	hide()
