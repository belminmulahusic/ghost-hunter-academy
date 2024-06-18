extends Node

var help_messages: Array[TimedHelpMessage] = [
	(
		TimedHelpMessage
		. new((
				HelpMessage.new( "Identify the spirit using the evidence collection and "
					+ "GhostWiki to find the correct exorcism item.", 15 )
			), 20 )
	),
	TimedHelpMessage.new(
		HelpMessage.new("You'll find your remaining items in your backpack.", 5), 10
	),
	TimedHelpMessage.new(
		HelpMessage.new("Find the ghost room using an EMF meter or a thermometer.", 10), 40
	),
	TimedHelpMessage.new(
		HelpMessage.new("Investigate the ghost room and determine the type of spirit.", 10), 30
	),
	TimedHelpMessage.new(
		HelpMessage.new(
			"Warning: If the spirit grows tired of your presence, it will start hunting you.", 20
		),
		30
	),
	TimedHelpMessage.new(HelpMessage.new("There are spots on the map where you can hide.", 5), 20),
	TimedHelpMessage.new(
		HelpMessage.new(
			"Use the correct item near the spirit to exorcise it. Check the evidence collection.",
			15
		),
		60
	)
]

@onready var next_help: Timer = $NextHelp

func _ready() -> void:
	Settings.player_help_setting_changed.connect(_on_next_help_timeout)
	Global.pause_help_pipeline.connect(_on_pause)

func _on_pause(paused: bool) -> void:
	next_help.paused = paused

func _on_next_help_timeout() -> void:
	if not Settings.show_player_help:
		return
	var next_message: TimedHelpMessage = help_messages.pop_front() as TimedHelpMessage
	if next_message:
		Global.show_help_text.emit(next_message.message)
	if !help_messages.is_empty():
		next_help.wait_time = next_message.next
		next_help.start()
