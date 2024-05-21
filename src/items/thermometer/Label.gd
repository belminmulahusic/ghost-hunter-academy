extends Label


func _process(_delta: float) -> void:
	if Global.current_room != null:
		self.text = str(round(Global.current_room.current_temperature * 10)/10) + "°C"
