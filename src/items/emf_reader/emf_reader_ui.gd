extends Control

var item: Item
@onready var sprite: Sprite2D = %EmfValue


func _on_emf_reader_cooldown_timeout() -> void:
	if Global.ghost_room == Global.player_room:
		if Global.ghost.ghost_object.is_emf5:
			sprite.frame = randi_range(3, 5)
		else:
			sprite.frame = randi_range(1, 4)
	else:
		if sprite.vframes > 0 && 0 <= 0:
			sprite.frame = randi_range(0, 2)
