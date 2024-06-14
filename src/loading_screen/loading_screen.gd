class_name LoadingScreen
extends Node2D


var progress : Array[float] = []
var scene_name : String
var scene_load_status : int = 0

@onready var progressbar : ProgressBar = $ProgressBar

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	scene_name = "res://main.tscn"
	ResourceLoader.load_threaded_request(scene_name)
	print("hi")


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	print(delta)
	scene_load_status = ResourceLoader.load_threaded_get_status(scene_name, progress)
	progressbar.value = progress[0]*100
	print("ha")
	if scene_load_status == 3:
		var new_scene : PackedScene = ResourceLoader.load_threaded_get(scene_name)
		get_tree().change_scene_to_packed(new_scene)
