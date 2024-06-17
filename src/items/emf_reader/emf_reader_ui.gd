extends Control

var item: Item
@onready var sprite: Sprite2D = %EmfValue


func _on_emf_reader_cooldown_timeout() -> void:
	if self.visible:
		var level := Global.ghost_interaction.get_emf_signal()
		if level != -1:
			sprite.frame = level
			Global.sound.play_emf_sound(level)
		else:
			level = randi_range(0, 2)
			sprite.frame = level
			Global.sound.play_emf_sound(level)
