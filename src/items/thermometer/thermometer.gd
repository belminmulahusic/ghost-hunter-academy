extends Control


var displayed_temperature: float = 20.0
var time_accumulator: float = 0.0
var speed : float = 50 # Thermometer speed. Lower number = faster.
var update_time : float = 2 # Thermometer display update time

@onready var label: Label = $ThermometerHousing/Label


func _process(_delta: float) -> void:
	time_accumulator += _delta
	if Global.player_room != null:
		var target_temperature: float = Global.player_room.current_temperature
		var interpolation_factor: float = 1.0 - pow(0.01, _delta / 50.0)
		displayed_temperature = lerp(displayed_temperature, target_temperature, interpolation_factor)
		if time_accumulator >= update_time:
			time_accumulator -= update_time
			label.text = str(displayed_temperature).pad_decimals(1) + "°C"
