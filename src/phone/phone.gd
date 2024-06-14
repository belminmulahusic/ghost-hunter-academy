class_name Phone
extends Node2D

var current_app : Control

@onready var evidence_app := $Apps/evidence


func _ready() -> void:
	pass



func _on_restart_pressed() -> void:
	get_tree().reload_current_scene()


func _on_evidence_pressed() -> void:
	current_app = evidence_app
