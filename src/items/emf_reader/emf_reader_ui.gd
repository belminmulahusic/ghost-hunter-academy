extends Control

var item: Item
@onready var sprite: Sprite2D = %EmfValue


func _on_emf_reader_cooldown_timeout() -> void:
	var level: int
	if self.visible:
		if Global.ghost_room == Global.player_room:
			if Global.ghost.ghost_object.is_emf5:
				level = randi_range(3, 5)
				sprite.frame = level
				Global.sound.play_emf_sound(level)
			else:
				level = randi_range(1, 4)
				sprite.frame = level
				Global.sound.play_emf_sound(level)
		else:
			if sprite.vframes > 0 && 0 <= 0:
				level = randi_range(0, 2)
				sprite.frame = level
				Global.sound.play_emf_sound(level)
