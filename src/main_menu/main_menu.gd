class_name MainMenu
extends CanvasLayer

var slider := preload("res://ui/assets/slider.png")
var slider_focused := preload("res://ui/assets/slider_highlighted.png")

@onready var play_button : TextureButton = $main/MenuButtons/PlayButton
@onready var options_menu : Control = $options
@onready var main_menu : HBoxContainer = $main
@onready var master_slider : HSlider = (
	$options/settings/container/sounds/slider/master)
@onready var sfx_slider : HSlider = (
	$options/settings/container/sounds/slider/sfx)
@onready var music_slider : HSlider = (
	$options/settings/container/sounds/slider/music)
@onready var ambient_slider : HSlider = (
	$options/settings/container/sounds/slider/ambient)
@onready var joystick_left : CheckButton = (
	$options/settings/container/controls/VBoxContainer/joystick_left)
@onready var player_hints : CheckButton = (
	$options/settings/container/controls/VBoxContainer/player_hints)
@onready var player_help : CheckButton = (
	$options/settings/container/controls/VBoxContainer/player_help)

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	main_menu.show()


func _on_play_button_pressed() -> void:
	Global.sound.play_ui_cursor_sound()
	Global.main_scene.load_level()


func _on_option_button_pressed() -> void:
	main_menu.hide()
	options_menu.show()


func _on_back_to_main_pressed() -> void:
	options_menu.hide()
	main_menu.show()


func _on_options_visibility_changed() -> void:
	master_slider.grab_focus()
	master_slider.value = Settings.master_volume
	sfx_slider.value = Settings.sfx_volume
	music_slider.value = Settings.bgm_volume
	ambient_slider.value = Settings.ambient_volume
	joystick_left.button_pressed = Settings.left_oriented
	player_help.button_pressed = Settings.show_player_help
	player_hints.button_pressed = Settings.show_keybindings


func _on_master_value_changed(value: float) -> void:
	Settings.master_volume = value
	Settings.volume_master_setting_changed.emit()


func _on_sfx_value_changed(value: float) -> void:
	Settings.sfx_volume = value
	Settings.volume_sfx_setting_changed.emit()


func _on_ambient_value_changed(value: float) -> void:
	Settings.ambient_volume = value
	Settings.volume_ambient_setting_changed.emit()


func _on_music_value_changed(value: float) -> void:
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
	play_button.grab_focus()


func _on_master_focus_entered() -> void:
	pass


func _on_master_focus_exited() -> void:
	pass # Replace with function body.


func _on_play_button_focus_entered() -> void:
	#Global.sound.play_ui_cursor_sound()
	pass



func _on_option_button_focus_entered() -> void:
	#Global.sound.play_ui_cursor_sound()
	pass
