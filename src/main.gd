class_name MainScene
extends Node

func _ready() -> void:
	Global.main_scene = self
	Global.sound = $Sound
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
	var packed_scene: PackedScene = load("res://main_menu/main_menu.tscn")
	var scene := packed_scene.instantiate()
	load_scene(scene)

func load_level() -> void:
	load_with_loadscreen("level/level.tscn")

func load_char_creator() -> void:
	var packed_scene: PackedScene = load("res://char_creator/char_creator.tscn")
	var scene := packed_scene.instantiate()
	load_scene(scene)

func load_with_loadscreen(path: String, parent: Node = null) -> void:
	var packed_scene: PackedScene = load("res://loading_screen/loading_screen.tscn")
	var scene: LoadingScreen = packed_scene.instantiate()
	add_sibling(scene)
	scene.load(path, parent)

func load_end_screen(won: bool) -> void:
	var packed_scene: PackedScene = load(
		"res://ui/game_over_scene/game_over_scene.tscn"
	)
	var scene: GameOverScreen = packed_scene.instantiate() as GameOverScreen
	scene.is_game_won = won
	load_scene(scene)
