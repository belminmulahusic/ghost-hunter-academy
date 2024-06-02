extends Control

@onready var label: Label= $ThermometerHousing/Label

func _process(_delta: float) -> void:
	if Global.player_room != null:
		label.text = str(Global.player_room.current_temperature).pad_decimals(1) + "°C"
