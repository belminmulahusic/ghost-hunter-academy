class_name GameSounds
extends AudioStreamPlayer

# konstanten auch typ geben?
const background_music = preload("res://sounds/assets/background_music.mp3")

func _ready() -> void:
	print("hello")
	Global.sound = self
	Global.sound.play_background_music()

func _play_music(music: AudioStream, volume: float = 0.0) -> void:
	if stream == music:
		return
	
	stream = music
	volume_db = volume
	print(self)
	play()	

func play_background_music() -> void:
	_play_music(background_music)

func play_FX(audio: AudioStream, volume:float = 0.0) -> void:
	var fx_player: AudioStreamPlayer = AudioStreamPlayer.new()
	fx_player.stream = audio
	fx_player.name = "FX_PLAYER"
	fx_player.volume_db = volume
	
	add_child(fx_player)
	fx_player.play()
	
	await fx_player.finished
	fx_player.queue_free()
