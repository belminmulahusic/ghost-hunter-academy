class_name MainScene
extends Node

var main_menu: PackedScene = preload("res://main_menu/main_menu.tscn")
var loading_screen: PackedScene = preload("res://loading_screen/loading_screen.tscn")
var game_over_scene: PackedScene = preload(
		"res://ui/game_over_scene/game_over_scene.tscn"
	)
var character_creator: PackedScene = preload("res://char_creator/char_creator.tscn")

@onready var save_game_manager: SaveGameManager = $SaveGameManager

func _ready() -> void:
	Global.main_scene = self
	Global.sound = $Sound
	Global.load_game.connect(save_game_manager.load_game)
	Global.save_game.connect(save_game_manager.save_game)

	load_main_menu()

func _unload_current_scene() -> void:
	if is_instance_valid(Global.current_scene):
		Global.current_scene.queue_free()
	Global.current_scene = null


func load_scene(scene: Node) -> void:
	_unload_current_scene()
	Global.current_scene = scene
	add_child(scene)


func load_main_menu() -> void:
	var scene := main_menu.instantiate()
	load_scene(scene)

func load_level() -> void:
	load_with_loadscreen("level/level.tscn")

func load_char_creator() -> void:
	var scene := character_creator.instantiate()
	load_scene(scene)

func load_with_loadscreen(path: String, parent: Node = null) -> void:
	var scene: LoadingScreen = loading_screen.instantiate()
	add_sibling(scene)
	scene.load(path, parent)

func load_end_screen(won: bool) -> void:
	var scene: GameOverScreen = game_over_scene.instantiate() as GameOverScreen
	scene.is_game_won = won
	load_scene(scene)
