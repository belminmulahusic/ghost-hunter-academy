class_name MainMenu
extends CanvasLayer

var slider := preload("res://ui/assets/slider.png")
var slider_focused := preload("res://ui/assets/slider_highlighted.png")
var controller_input : bool = false

@onready var play_button : TextureButtonPlus = $main/MenuButtons/PlayButton
@onready var options_menu : Control = $options
@onready var main_menu : HBoxContainer = $main
@onready var master_slider : HSliderPlus = (
	$options/con/settings/con/container/sounds/slider/master)
@onready var sfx_slider : HSliderPlus = (
	$options/con/settings/con/container/sounds/slider/sfx)
@onready var music_slider : HSliderPlus = (
	$options/con/settings/con/container/sounds/slider/music)
@onready var ambient_slider : HSliderPlus = (
	$options/con/settings/con/container/sounds/slider/ambient)
@onready var joystick_left : CheckButtonPlus = (
	$options/con/settings/con/container/controls/VBoxContainer/joystick_left)
@onready var player_hints : CheckButtonPlus = (
	$options/con/settings/con/container/controls/VBoxContainer/player_hints)
@onready var player_help : CheckButtonPlus = (
	$options/con/settings/con/container/controls/VBoxContainer/player_help)
@onready var ui_sfx_slider : HSliderPlus = (
	$options/con/settings/con/container/sounds/slider/ui_sfx)

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	main_menu.show()
	if !DisplayServer.is_touchscreen_available():
		for button : Control in get_tree().get_nodes_in_group("UI_buttons"):
			button.set_focus_mode(button.FOCUS_ALL)

func _input(event: InputEvent) -> void:
	if event is InputEventScreenTouch:
		controller_input = false
		for button : Control in get_tree().get_nodes_in_group("UI_buttons"):
			button.set_focus_mode(button.FOCUS_NONE)

	if !controller_input:
		if event is InputEventJoypadButton:
			controller_input = true
			for button : Control in get_tree().get_nodes_in_group("UI_buttons"):
				button.set_focus_mode(button.FOCUS_ALL)
			if main_menu.visible:
				play_button.grab_focus()
			else:
				master_slider.grab_focus()


func _on_play_button_pressed() -> void:
	Global.main_scene.load_level()


func _on_option_button_pressed() -> void:
	main_menu.hide()
	options_menu.show()


func _on_back_to_main_pressed() -> void:
	options_menu.hide()
	main_menu.show()


func _on_options_visibility_changed() -> void:
	master_slider.play_focus_sound = false
	if master_slider.focus_mode:
		master_slider.grab_focus()
	master_slider.play_focus_sound = true
	master_slider.value = Settings.master_volume
	sfx_slider.value = Settings.sfx_volume
	music_slider.value = Settings.bgm_volume
	ambient_slider.value = Settings.ambient_volume
	ui_sfx_slider.value = Settings.ambient_volume
	joystick_left.button_pressed = Settings.left_oriented
	player_help.button_pressed = Settings.show_player_help
	player_hints.button_pressed = Settings.show_keybindings


func _on_master_value_changed(value: float) -> void:
	Global.sound.play_ui_feedback("Master")
	Settings.master_volume = value
	Settings.volume_master_setting_changed.emit()


func _on_sfx_value_changed(value: float) -> void:
	Global.sound.play_ui_feedback("SFX")
	Settings.sfx_volume = value
	Settings.volume_sfx_setting_changed.emit()


func _on_ambient_value_changed(value: float) -> void:
	Global.sound.play_ui_feedback("Ambient")
	Settings.ambient_volume = value
	Settings.volume_ambient_setting_changed.emit()


func _on_music_value_changed(value: float) -> void:
	Global.sound.play_ui_feedback("BGM")
	Settings.bgm_volume = value
	Settings.volume_bgm_setting_changed.emit()


func _on_player_hints_toggled(toggled_on: bool) -> void:
	Settings.show_keybindings = toggled_on
	Settings.player_hint_setting_changed.emit()


func _on_player_help_toggled(toggled_on: bool) -> void:
	Settings.show_player_help = toggled_on
	Settings.player_help_setting_changed.emit()


func _on_joystick_left_toggled(toggled_on: bool) -> void:
	Settings.left_oriented = toggled_on
	Settings.left_oriented_setting_changed.emit()


func _on_main_visibility_changed() -> void:
	play_button.play_focus_sound = false
	if play_button.focus_mode:
		play_button.grab_focus()
	play_button.play_focus_sound = true


func _on_ui_sfx_value_changed(value: float) -> void:
	Global.sound.play_ui_feedback("UI_SFX")
	Settings.ui_sfx_volume = value
	Settings.volume_ui_sfx_setting_changed.emit()


func _on_char_creator_button_pressed() -> void:
	Global.main_scene.load_char_creator()
