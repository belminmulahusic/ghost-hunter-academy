extends CanvasLayer


func _ready() -> void:
	Global.item_hud = $ActiveItemHud



func _on_ingame_menu_game_paused(paused: bool) -> void:
	if paused:
		$ColorRect.show()
	else:
		$ColorRect.hide()
