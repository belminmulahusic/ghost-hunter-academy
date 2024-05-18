extends Node

@onready var hud : CanvasLayer = $Hud
@onready var map : Node2D = $Map


func _ready() -> void:
	Global.main_scene = self
	Global.player = $Player
	Global.ghost = $Ghost
	load_level("map_2")
	
	
func unload_level() -> void:
	if (is_instance_valid(Global.current_level)):
		Global.current_level.queue_free()
	Global.current_level = null
	
func load_level(level_name : String) -> void:
	unload_level()
	var path := "res://level/map/%s.tscn" % level_name
	var resource :PackedScene = ResourceLoader.load(path)
	if (resource):
		Global.current_level = resource.instantiate()
		map.add_child(Global.current_level)
				
