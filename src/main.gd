class_name MainScene
extends Node

func _ready() -> void:
	Global.main_scene = self
	load_main_menu()

func _unload_current_scene() -> void:
	if is_instance_valid(Global.current_scene):
		Global.current_scene.queue_free()
	Global.current_scene = null


func load_scene(scene: Node) -> void:
	_unload_current_scene()
	Global.current_scene = scene
	# Warum von global? Ist man hier nicht schon in der main scene?
	Global.main_scene.add_child(scene)


func load_main_menu() -> void:
	var packed_scene: PackedScene = load("res://main_menu/main_menu.tscn")
	var scene := packed_scene.instantiate()
	load_scene(scene)


func load_level() -> void:
	var packed_scene: PackedScene = load("res://loading_screen/loading_screen.tscn")
	var scene := packed_scene.instantiate()
	load_scene(scene)

func load_win_scene() -> void:
	var packed_scene: PackedScene = load(
		"res://ui/game_over_scene/game_over_scene.tscn"
	)
	var scene: GameOverScreen = packed_scene.instantiate() as GameOverScreen
	scene.is_game_won = true
	load_scene(scene)

func load_lose_scene() -> void:
	var packed_scene: PackedScene = load(
		"res://ui/game_over_scene/game_over_scene.tscn"
	)
	var scene: GameOverScreen = packed_scene.instantiate() as GameOverScreen
	scene.is_game_won = false
	load_scene(scene)
