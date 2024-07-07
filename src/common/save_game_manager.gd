class_name SaveGameManager
extends Node

const SAVE_GAME_PATH := "user://savegame"

var game_data: Array[BaseSaveData]
var unused_game_data: Array[BaseSaveData]


func save_game() -> void:
	var game_save := GameSaveData.new()

	game_data = []

	for ug in unused_game_data:
		game_data.append(ug)

	get_tree().call_group("persist", "on_save", game_data)
	game_save.data = game_data
	ResourceSaver.save(game_save, SAVE_GAME_PATH + _get_extension())



func load_game() -> void:
	if not ResourceLoader.exists(SAVE_GAME_PATH + _get_extension()):
		return

	var game_save: GameSaveData = (
		ResourceLoader.load(SAVE_GAME_PATH + _get_extension()) as GameSaveData
	)
	if not game_save:
		return

	game_data = []
	unused_game_data = []

	for data: BaseSaveData in game_save.data:
		if get_tree().get_nodes_in_group(data.scene_group).is_empty():
			unused_game_data.append(data)
			continue
		for parent: Node in get_tree().get_nodes_in_group(data.scene_group):
			if is_instance_valid(parent) and parent.has_method("on_load"):
				@warning_ignore("unsafe_method_access")
				parent.on_load(data)


func _get_extension() -> String:
	return ".tres" if OS.is_debug_build() else ".res"
