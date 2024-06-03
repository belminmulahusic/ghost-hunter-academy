class_name GameSounds
extends AudioStreamPlayer

# konstanten auch typ geben?
var background_music: AudioStream

var footstep_player: AudioStreamPlayer = AudioStreamPlayer.new()
var footstep_volume: float = 1.0

func _ready() -> void:
	footstep_player.stream = preload("res://sounds/assets/footsteps.ogg")
	footstep_player.name = "FX_PLAYER"
	footstep_player.volume_db = footstep_volume
	add_child(footstep_player)

	Global.sound = self
	Global.sound.play_background_music()

func _play_music(music: AudioStream, volume: float = 0.0) -> void:
	if stream == music:
		return
	
	stream = music
	volume_db = volume
	play()	

func play_background_music() -> void:
	_play_music(background_music_randomizer(), -40)

func play_FX(audio: AudioStream, volume:float = 0.0) -> void:
	var fx_player: AudioStreamPlayer = AudioStreamPlayer.new()
	fx_player.stream = audio
	fx_player.name = "FX_PLAYER"
	fx_player.volume_db = volume
	
	add_child(fx_player)
	fx_player.play()
	await fx_player.finished
	fx_player.queue_free()

func hunt_music() -> void:
	pass

func background_music_randomizer() -> AudioStream:
	var nmbr: int = randi_range(1,4)
	if nmbr == 1:
		return preload("res://sounds/assets/Background_roaming_1.mp3")
	elif nmbr == 2:
		return preload("res://sounds/assets/Background_roaming_2.mp3")
	elif nmbr == 3:
		return preload("res://sounds/assets/Background_roaming_3.mp3")
	else:
		return preload("res://sounds/assets/Background_roaming_4.mp3")


func footsteps_start() -> void:
	if !footstep_player.playing:
		footstep_player.play()


func footsteps_stop() -> void:
	footstep_player.stop()
