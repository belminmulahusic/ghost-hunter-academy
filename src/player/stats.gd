class_name Stats
extends Node

var stats := {
	"rounds_played": 0,
	"wins": 0,
	"loses": 0,
	"total_time_played": 0,
	"personal_best": 0,
	"AP_earned": 0
}

func _ready() -> void:
	Global.level_ended.connect(on_game_ended)
	Global.academy_points_added.connect(on_academy_points_added)

func on_game_ended(state: bool) -> void:
	if state:
		stats.wins += 1
	else:
		stats.loses += 1
	stats.rounds_played += 1
	
	stats.total_time_played += Global.round_time
	
	if Global.round_time < stats.personal_best:
		stats.personal_best = Global.round_time

func on_academy_points_added(value: int) -> void:
	stats.AP_earned += value

func get_wins() -> String:
	return str(stats.wins)

func get_loses() -> String:
	return str(stats.loses)

func get_rounds_played() -> String:
	return str(stats.rounds_played)

func get_total_time_played() -> String:
	return "" 

func format_time(_seconds: float) -> String:
	var seconds := int(_seconds) % 60
	var minutes := int((seconds/60.0))%60
	var hours := (seconds/60.0)/60.0
	
	return "%02d:%02d:%02d" % [hours, minutes, seconds]

func on_save(data: Array[BaseSaveData]) -> void:
	data.append(StatsSaveData.new("stats_save", stats))

func on_load(data: BaseSaveData) -> void:
	var stats_load := data as StatsSaveData
	stats = stats_load.entries
