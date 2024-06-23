class_name SaveGameManager
extends Node


func save_game() -> void:
	var game_save := GameSaveData.new()
	var saved_data: Array[BaseSaveData] = []

	get_tree().call_group("persist", "on_save", saved_data)
	game_save.data = saved_data
	ResourceSaver.save(game_save, "user://savegame.tres")

func load_game() -> void:
	var game_save: GameSaveData = ResourceLoader.load("user://savegame.tres") as GameSaveData
	if not game_save:
		return

	for data: BaseSaveData in game_save.data:
		if has_node(data.scene_path):
			var parent := get_node(data.scene_path)
			if is_instance_valid(parent) and parent.has_method("on_load"):
				@warning_ignore("unsafe_method_access")
				parent.on_load(data)
