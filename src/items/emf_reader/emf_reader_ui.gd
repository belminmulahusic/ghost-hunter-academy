extends Control

var item: Item
@onready var sprite: Sprite2D = %EmfValue

func _on_emf_reader_cooldown_timeout() -> void:
	if self.visible:
		var level := Global.ghost_interaction.get_emf_signal()
		if level != -1:
			sprite.frame = level
			play_emf_sound(level)
		else:
			level = randi_range(0, 2)
			sprite.frame = level
			play_emf_sound(level)
			
func play_emf_sound(level: int) -> void:
	if level > 0:
		if !Global.sound.emf_player.playing:
			Global.sound.emf_player.play()
		match level:
			1:
				Global.sound.emf_player.pitch_scale = 0.8
			2:
				Global.sound.emf_player.pitch_scale = 0.9
			3:
				Global.sound.emf_player.pitch_scale = 1
			4:
				Global.sound.emf_player.pitch_scale = 1.1
			_:
				Global.sound.emf_player.pitch_scale = 1.2
