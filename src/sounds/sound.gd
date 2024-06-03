class_name GameSounds
extends AudioStreamPlayer


# konstanten auch typ geben?
var background_music: AudioStream

var footstep_player: AudioStreamPlayer = AudioStreamPlayer.new()
var footstep_volume: float = -10
@onready var hunt_music: AudioStream = preload("res://sounds/assets/hunt_music.mp3")

func _ready() -> void:
	footstep_player.stream = preload("res://sounds/assets/footsteps.ogg")
	footstep_player.name = "FX_PLAYER"
	footstep_player.volume_db = footstep_volume
	add_child(footstep_player)

	Global.sound = self
	Global.sound.play_background_music()
	connect("finished", play_background_music)

func _play_music(music: AudioStream, volume: float = 0.0) -> void:
	stream = music
	volume_db = volume
	play()

func play_background_music(audio: AudioStream = background_music_randomizer(),\
		volume:float = -30) -> void:
	_play_music(audio, volume)

func play_fx(audio: AudioStream, volume:float = 0.0) -> void:
	var fx_player: AudioStreamPlayer = AudioStreamPlayer.new()
	fx_player.stream = audio
	fx_player.name = "FX_PLAYER"
	fx_player.volume_db = volume

	add_child(fx_player)
	fx_player.play()
	await fx_player.finished
	fx_player.queue_free()

func background_music_randomizer() -> AudioStream:
	var nmbr: int = randi_range(1,4)
	match nmbr:
		1:
			return preload("res://sounds/assets/Background_roaming_1.mp3")
		2:
			return preload("res://sounds/assets/Background_roaming_2.mp3")
		3:
			return preload("res://sounds/assets/Background_roaming_3.mp3")
		_:
			return preload("res://sounds/assets/Background_roaming_4.mp3")


func footsteps_start() -> void:
	if !footstep_player.playing:
		footstep_player.play()


func footsteps_stop() -> void:
	footstep_player.stop()


func start_hunt_music() -> void:
	play_background_music(hunt_music)

func stop_hunt_music() -> void:
	play_background_music()
