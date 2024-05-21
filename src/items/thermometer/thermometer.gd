extends Control

var item: Item
@onready var label := $TextureRect/Label

func _process(_delta: float) -> void:
	if Global.player_room != null:
		label.text = str(round(Global.player_room.current_temperature * 10)/10) + "°C"
