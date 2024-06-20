class_name LoadingScreen
extends CanvasLayer

var scene_load_status : int = 0
var scene_path: String
var parent: Node

@onready var loading_circle : AnimatedSprite2D = $Control/loading_circle

# Called when the node enters the scene tree for the first time.
func load(_scene_path: String, _parent: Node = null) -> void:
	scene_path = _scene_path
	parent = _parent

	var state := ResourceLoader.load_threaded_request(scene_path, "PackedScene")
	if state == OK:
		set_process(true)
	loading_circle.play("loading")


func _process(_delta: float) -> void:
	scene_load_status = ResourceLoader.load_threaded_get_status(scene_path)
	match scene_load_status:
		ResourceLoader.ThreadLoadStatus.THREAD_LOAD_INVALID_RESOURCE:
			set_process(false)
			print("error: Loading invalid file!")
			return
		ResourceLoader.ThreadLoadStatus.THREAD_LOAD_FAILED:
			set_process(false)
			print("error: Loading failed!")
			return
		ResourceLoader.ThreadLoadStatus.THREAD_LOAD_LOADED:
			set_process(false)
			var scene: PackedScene = ResourceLoader.load_threaded_get(scene_path)
			loading_circle.stop()
			if parent:
				parent.add_child(scene.instantiate())
			else:
				Global.main_scene.load_scene(scene.instantiate())
			queue_free()
