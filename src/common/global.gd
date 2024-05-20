extends Node

var main_scene: Node
var item_slot := preload("res://ui/hotbar/item_slot.tscn")
var player: Node2D
var hud: CanvasLayer
var item_hud: Control
var item_container: Node
var current_room: Room
var current_level: Node2D

var ghost: GhostMain
var ghost_spawnpoints : Array
var is_flashlight_on : bool
