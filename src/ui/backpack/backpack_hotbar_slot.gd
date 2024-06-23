class_name BackpackHotbarSlot
extends TextureButton

signal hotbar_pressed(slot: int)
@export var slot_index := -1  # identify hotbar location
var texture_active := preload("res://ui/hotbar/assets/item_slot_active.png")

@onready var icon: TextureRect = $Icon

func _ready() -> void:
	var item := Global.player.inventory.inventory[slot_index]
	if item:
		icon.texture = item.texture


func _button_pressed() -> void:
	hotbar_pressed.emit(slot_index)

func set_active() -> void:
	texture_normal = texture_active
	call_deferred("grab_focus")
