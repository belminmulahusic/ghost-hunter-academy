class_name LoadingScreen
extends CanvasLayer


var progress : Array[float] = []
var scene_name : String
var scene_load_status : int = 0

@onready var progressbar : ProgressBar = $ProgressBar

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	scene_name = "level/level.tscn"
	var state := ResourceLoader.load_threaded_request(scene_name, "PackedScene")
	if state == OK:
		set_process(true)


func _process(_delta: float) -> void:
	scene_load_status = ResourceLoader.load_threaded_get_status(scene_name, progress)
	match scene_load_status:
		ResourceLoader.ThreadLoadStatus.THREAD_LOAD_INVALID_RESOURCE:
			set_process(false)
			print("error")
			return
		ResourceLoader.ThreadLoadStatus.THREAD_LOAD_FAILED:
			set_process(false)
			print("error")
			return
		ResourceLoader.ThreadLoadStatus.THREAD_LOAD_LOADED:
			set_process(false)
			# *2 nur temporäre Lösung
			progressbar.value = progress[0]*2
			var scene: PackedScene = ResourceLoader.load_threaded_get(scene_name)
			Global.main_scene.load_scene(scene.instantiate())
		ResourceLoader.ThreadLoadStatus.THREAD_LOAD_IN_PROGRESS:
			# *2 nur temporäre Lösung
			progressbar.value = progress[0]*2
