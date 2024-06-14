class_name Phone
extends Node2D


@onready var evidence_app := $Apps/evidence

var current_app : Control

func _ready() -> void:
	pass
	
	
	
func _process(delta: float) -> void:
	pass


func _on_restart_pressed() -> void:
	get_tree().reload_current_scene()


func _on_evidence_pressed() -> void:
	current_app = evidence_app
