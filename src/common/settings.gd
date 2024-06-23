extends Node

signal volume_master_setting_changed
signal volume_bgm_setting_changed
signal volume_sfx_setting_changed
signal volume_ambient_setting_changed
signal volume_ui_sfx_setting_changed

signal player_help_setting_changed
signal player_hint_setting_changed
signal left_oriented_setting_changed

const SETTINGS_FILE_PATH := "user://settings.cfg"
var config := ConfigFile.new()

var master_volume: float
var bgm_volume: float
var sfx_volume: float
var ambient_volume: float
var ui_sfx_volume : float

var left_oriented: bool

var show_keybindings: bool
var show_player_help: bool

func _ready() -> void:
	volume_master_setting_changed.connect(_on_settings_changed)
	volume_bgm_setting_changed.connect(_on_settings_changed)
	volume_sfx_setting_changed.connect(_on_settings_changed)
	volume_ambient_setting_changed.connect(_on_settings_changed)
	volume_ui_sfx_setting_changed.connect(_on_settings_changed)
	left_oriented_setting_changed.connect(_on_settings_changed)
	player_help_setting_changed.connect(_on_settings_changed)
	player_hint_setting_changed.connect(_on_settings_changed)

	if !FileAccess.file_exists(SETTINGS_FILE_PATH):
		config.set_value("volume", "master", 0.5)
		config.set_value("volume", "bgm", 0.5)
		config.set_value("volume", "sfx", 0.5)
		config.set_value("volume", "ambient", 0.5)
		config.set_value("volume", "ui_sfx", 0.5)
		config.set_value("hud", "left_oriented", false)
		config.set_value("help", "show_player_help", true)
		config.set_value("help", "show_keybindings", true)

		config.save(SETTINGS_FILE_PATH)
	load_data()

func _on_settings_changed() -> void:
	save_data()

func load_data() -> void:
	var status := config.load(SETTINGS_FILE_PATH)

	if status == OK:
		master_volume = config.get_value("volume", "master", 0.5)
		bgm_volume = config.get_value("volume", "bgm", 0.5)
		sfx_volume = config.get_value("volume", "sfx", 0.5)
		ambient_volume = config.get_value("volume", "ambient", 0.5)
		ui_sfx_volume = config.get_value("volume", "ui_sfx", 0.5)

		left_oriented = config.get_value("hud", "left_oriented", false)
		show_player_help = config.get_value("help", "show_player_help", true)
		show_keybindings = config.get_value("help", "show_keybindings", true)

func save_data() -> void:
	config.set_value("volume", "master", master_volume)
	config.set_value("volume", "bgm", bgm_volume)
	config.set_value("volume", "sfx", sfx_volume)
	config.set_value("volume", "ambient", ambient_volume)
	config.set_value("volume", "ui_sfx", ui_sfx_volume)

	config.set_value("hud", "left_oriented", left_oriented)
	config.set_value("help", "show_player_help", show_player_help)
	config.set_value("help", "show_keybindings", show_keybindings)

	config.save(SETTINGS_FILE_PATH)
