class_name BackpackItemSlot
extends Control

var slot_index := -1
var texture_active := preload("res://ui/backpack/assets/slot_active.png")
@onready var icon: TextureRect = $Background/Icon
@onready var background: TextureButton = $Background

func _ready() -> void:
	var item := Global.player.backpack.inventory[slot_index]
	if item:
		icon.texture = item.texture

func set_active() -> void:
	background.texture_normal = texture_active
	call_deferred("grab_focus")


func _on_slot_pressed() -> void:
	Global.player.backpack.active_slot_index = slot_index
	Global.storage_updated.emit()
