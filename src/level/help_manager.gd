extends Node

var start_help_messages: Array[TimedHelpMessage] = [
	TimedHelpMessage.new(
		HelpMessage.new("Identify the spirit to exorcise it with the correct item.", 10), 15
	),
	TimedHelpMessage.new(
		HelpMessage.new("You'll find your remaining items in your backpack.", 5), 10
	),
	TimedHelpMessage.new(
		HelpMessage.new("Find the ghost room using an EMF meter or a thermometer.", 10), 0
	)
]

var room_help_messages: Array[TimedHelpMessage] = [

]

@onready var next_help: Timer = $NextHelp


func _on_next_help_timeout() -> void:
	var next_message: TimedHelpMessage = start_help_messages.pop_front() as TimedHelpMessage
	Global.show_help_text.emit(next_message.message)
	if !start_help_messages.is_empty():
		next_help.wait_time = next_message.next
		next_help.start()
