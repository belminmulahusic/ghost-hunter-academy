# gdlint: disable = max-public-methods
class_name GameSounds
extends AudioStreamPlayer

enum AudioBusChannels { MASTER, BGM, SFX, AMBIENT, UI_SFX}

@export var footstep_volume: float
@export var background_music_volume: int
@export var rain_volume: float
@export var hide_volume: float
@export var flashlight_volume: float
@export var emf_volume: float
@export var writing_volume: float
@export var hit_volume: float
@export var heal_volume: float
@export var water_running_volume: float
@export var toilet_flush_volume: float
@export var falling_books_volume: float
@export var jack_in_the_box_volume: float
@export var piano_volume: float
@export var bedside_lamp_volume: float
@export var heart_beat_volume: float
@export var ui_sfx_volume : float
@export var holy_water_volume: float
@export var holy_cross_volume: float
@export var magic_mirror_volume: float
@export var talisman_volume: float
@export var silver_bullet_volume: float

var background_music: AudioStream
var footstep_player: AudioStreamPlayer = AudioStreamPlayer.new()
var rain_player: AudioStreamPlayer = AudioStreamPlayer.new()
var emf_player: AudioStreamPlayer = AudioStreamPlayer.new()
var heartbeat_player: AudioStreamPlayer = AudioStreamPlayer.new()
var ui_sfx_player : AudioStreamPlayer = AudioStreamPlayer.new()

@onready var hunt_music: AudioStream = preload("res://sounds/assets/hunt_music.mp3")
@onready var hide_sound: AudioStream = preload("res://sounds/assets/closet_door.mp3")
@onready var heal_sound: AudioStream = preload("res://items/healing/assets/heal_sound.ogg")
@onready var flashlight_sound: AudioStream = preload("res://sounds/assets/flashlight.mp3")
@onready var writing_sound: AudioStream = preload("res://sounds/assets/writing_sound.mp3")
@onready var hit_sound: AudioStream = preload("res://sounds/assets/hit_sound.mp3")
@onready var water_running_sound: AudioStream = preload("res://sounds/assets/faucet_running.mp3")
@onready var toilet_flush_sound: AudioStream = preload("res://sounds/assets/toilet_flush.mp3")
@onready var falling_books_sound: AudioStream = preload("res://sounds/assets/falling_books.mp3")
@onready var jack_in_the_box_sound: AudioStream = \
				preload("res://sounds/assets/jack_in_the_box_sound.mp3")
@onready var piano_sound: AudioStream = preload("res://sounds/assets/old_piano_sound.mp3")
@onready var bedside_lamp_sound: AudioStream = preload("res://sounds/assets/bedside_lamp.mp3")
@onready var ui_cursor_sound : AudioStream = preload("res://sounds/assets/ui_cursor.mp3")
@onready var volume_change_sound : AudioStream = preload("res://sounds/assets/volume_sound.mp3")
@onready var toggle_on_sound : AudioStream = preload("res://sounds/assets/toggle_on.mp3")
@onready var toggle_off_sound : AudioStream = preload("res://sounds/assets/toggle_off.mp3")
@onready var ui_accept_sound : AudioStream = preload("res://sounds/assets/click_sound.mp3")
@onready var holy_water_sound: AudioStream = preload("res://sounds/assets/holy_water_sound.mp3")
@onready var holy_cross_sound: AudioStream = preload("res://sounds/assets/holy_cross_sound.mp3")
@onready var magic_mirror_sound: AudioStream = preload("res://sounds/assets/magic_mirror_sound.mp3")
@onready var talisman_sound: AudioStream = preload("res://sounds/assets/talisman_sound.mp3")
@onready var silver_bullet_sound: AudioStream = \
				preload("res://sounds/assets/silver_bullet_sound.mp3")
@onready var fade_in: Timer = $FadeIn
@onready var fade_out: Timer = $FadeOut
@onready var ui_feedback_player : AudioStreamPlayer = $UIPreview

func _ready() -> void:
	Settings.volume_master_setting_changed.connect(_on_master_volume_changed)
	Settings.volume_bgm_setting_changed.connect(_on_bgm_volume_changed)
	Settings.volume_sfx_setting_changed.connect(_on_sfx_volume_changed)
	Settings.volume_ambient_setting_changed.connect(_on_ambient_volume_changed)
	Settings.volume_ui_sfx_setting_changed.connect(_on_ui_sfx_volume_changed)

	AudioServer.set_bus_volume_db(AudioBusChannels.MASTER, linear_to_db(Settings.master_volume))
	AudioServer.set_bus_volume_db(AudioBusChannels.BGM, linear_to_db(Settings.bgm_volume))
	AudioServer.set_bus_volume_db(AudioBusChannels.SFX, linear_to_db(Settings.sfx_volume))
	AudioServer.set_bus_volume_db(AudioBusChannels.AMBIENT, linear_to_db(Settings.ambient_volume))
	AudioServer.set_bus_volume_db(AudioBusChannels.UI_SFX, linear_to_db(Settings.ui_sfx_volume))

	footstep_player.stream = preload("res://sounds/assets/footsteps.ogg")
	footstep_player.name = "FOOTSTEP_PLAYER"
	footstep_player.volume_db = footstep_volume
	footstep_player.bus = "Ambient"
	add_child(footstep_player)

	rain_player.stream = preload("res://sounds/assets/light_rain.mp3")
	rain_player.name = "Rain_PLAYER"
	rain_player.volume_db = rain_volume
	rain_player.bus = "Ambient"
	add_child(rain_player)
	rain_player.play()

	emf_player.stream = preload("res://sounds/assets/emf_sound.mp3")
	emf_player.name = "EMF_PLAYER"
	emf_player.volume_db = emf_volume
	emf_player.bus = "SFX"
	add_child(emf_player)

	heartbeat_player.stream = preload("res://sounds/assets/fast_heart_beat.mp3")
	heartbeat_player.name = "HEARTBEAT_PLAYER"
	heartbeat_player.volume_db = heart_beat_volume
	heartbeat_player.bus = "SFX"
	add_child(heartbeat_player)

	Global.sound = self
	play_background_music()
	connect("finished", play_background_music)


func _on_master_volume_changed() -> void:
	AudioServer.set_bus_volume_db(AudioBusChannels.MASTER, linear_to_db(Settings.master_volume))


func _on_bgm_volume_changed() -> void:
	AudioServer.set_bus_volume_db(AudioBusChannels.BGM, linear_to_db(Settings.bgm_volume))


func _on_sfx_volume_changed() -> void:
	AudioServer.set_bus_volume_db(AudioBusChannels.SFX, linear_to_db(Settings.sfx_volume))


func _on_ambient_volume_changed() -> void:
	AudioServer.set_bus_volume_db(AudioBusChannels.AMBIENT, linear_to_db(Settings.ambient_volume))


func _on_ui_sfx_volume_changed() -> void:
	AudioServer.set_bus_volume_db(AudioBusChannels.UI_SFX, linear_to_db(Settings.ui_sfx_volume))


func _play_music(music: AudioStream) -> void:
	stream = music
	volume_db = -60
	play()
	fade_in.start()


func play_background_music(audio: AudioStream = background_music_randomizer()) -> void:
	_play_music(audio)

func play_ui_feedback(audio_bus : String) -> void:
	ui_feedback_player.stream = volume_change_sound
	ui_feedback_player.bus = audio_bus
	ui_feedback_player.play()

func play_fx(audio: AudioStream, volume: float = -10) -> void:
	var fx_player: AudioStreamPlayer = AudioStreamPlayer.new()
	fx_player.stream = audio
	fx_player.name = "FX_PLAYER"
	fx_player.bus = "SFX"
	fx_player.volume_db = volume

	add_child(fx_player)
	fx_player.play()
	await fx_player.finished
	fx_player.queue_free()


func play_ui_fx(audio: AudioStream, volume: float = -10) -> void:
	var fx_player: AudioStreamPlayer = AudioStreamPlayer.new()
	fx_player.stream = audio
	fx_player.name = "UI_SFX_PLAYER"
	fx_player.bus = "UI_SFX"
	fx_player.volume_db = volume

	add_child(fx_player)
	fx_player.play()
	await fx_player.finished
	fx_player.queue_free()


func play_fx_2d(audio: AudioStream, position: Vector2, volume: float = 0.0) -> void:
	var fx_2d_player: AudioStreamPlayer2D = AudioStreamPlayer2D.new()
	fx_2d_player.stream = audio
	fx_2d_player.name = "FX_2D_PLAYER"
	fx_2d_player.bus = "SFX"
	fx_2d_player.volume_db = volume
	fx_2d_player.position = position
	fx_2d_player.max_distance = 200

	add_child(fx_2d_player)
	fx_2d_player.play()
	await fx_2d_player.finished
	fx_2d_player.queue_free()


func background_music_randomizer() -> AudioStream:
	var nmbr: int = randi_range(1, 3)
	match nmbr:
		1:
			return preload("res://sounds/assets/Background_roaming_1.mp3")
		2:
			return preload("res://sounds/assets/Background_roaming_2.mp3")
		_:
			return preload("res://sounds/assets/Background_roaming_3.mp3")


func footsteps_start(output: Vector2) -> void:
	if !footstep_player.playing:
		footstep_player.play()
	if Global.player.is_running:
		footstep_player.pitch_scale = 1.5
	else:
		if is_greater_or_less(output, 0.5):
			footstep_player.pitch_scale = 1
		else:
			footstep_player.pitch_scale = 0.5


func footsteps_stop() -> void:
	footstep_player.stop()


func start_hunt_music() -> void:
	play_background_music(hunt_music)


func stop_hunt_music() -> void:
	fade_out.start()


func _on_fade_in_timeout() -> void:
	if volume_db > background_music_volume:
		fade_in.stop()

	volume_db += 1


func _on_fade_out_timeout() -> void:
	if volume_db <= -60:
		fade_out.stop()

	volume_db -= 1

	if fade_out.is_stopped():
		play_background_music()


func play_hide_sound() -> void:
	play_fx(hide_sound, hide_volume)


func play_flashlight_sound() -> void:
	play_fx(flashlight_sound, flashlight_volume)


func play_emf_sound(level: int) -> void:
	if level > 0:
		if !emf_player.playing:
			emf_player.play()
		match level:
			1:
				emf_player.pitch_scale = 0.8
			2:
				emf_player.pitch_scale = 0.9
			3:
				emf_player.pitch_scale = 1
			4:
				emf_player.pitch_scale = 1.1
			_:
				emf_player.pitch_scale = 1.2


func play_damage_sound() -> void:
	play_fx(hit_sound, hit_volume)

func play_heartbeat_sound() -> void:
	if !heartbeat_player.playing:
		heartbeat_player.play()

func stop_heartbeat_sound() -> void:
	heartbeat_player.stop()

func play_exorcism_sound(item: String) -> void:
	if item == "Holy Cross":
		play_fx(holy_cross_sound, holy_cross_volume)
	elif item == "Holy Water":
		play_fx(holy_water_sound, holy_water_volume)
	elif item == "Magic Hand Mirror":
		play_fx(magic_mirror_sound, magic_mirror_volume)
	elif item == "Silver Bullet":
		play_fx(silver_bullet_sound, silver_bullet_volume)
	elif item == "Talisman":
		play_fx(talisman_sound, talisman_volume)

func play_writing_sound(position: Vector2) -> void:
	play_fx_2d(writing_sound, position, writing_volume)

func play_water_running_sound(position: Vector2) -> void:
	play_fx_2d(water_running_sound, position, water_running_volume)

func play_toilet_flush_sound(position: Vector2) -> void:
	play_fx_2d(toilet_flush_sound, position, toilet_flush_volume)

func play_falling_books_sound(position: Vector2) -> void:
	play_fx_2d(falling_books_sound, position, falling_books_volume)

func play_jack_in_the_box_sound(position: Vector2) -> void:
	play_fx_2d(jack_in_the_box_sound, position, jack_in_the_box_volume)

func play_piano_sound(position: Vector2) -> void:
	play_fx_2d(piano_sound, position, piano_volume)

func play_lamp_sound(position: Vector2) -> void:
	play_fx_2d(bedside_lamp_sound, position, bedside_lamp_volume)


func is_greater_or_less(vector: Vector2, value: float) -> bool:
	return vector.x > value or vector.x < -value or vector.y > value or vector.y < -value

func play_ui_cursor_sound() -> void:
	play_ui_fx(ui_cursor_sound, ui_sfx_volume)

func play_ui_accept_sound() -> void:
	play_ui_fx(ui_accept_sound, ui_sfx_volume)

func play_toggle_on_sound() -> void:
	play_ui_fx(toggle_on_sound, ui_sfx_volume)

func play_toggle_off_sound() -> void:
	play_ui_fx(toggle_off_sound, ui_sfx_volume)
