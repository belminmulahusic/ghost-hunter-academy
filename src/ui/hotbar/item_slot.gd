class_name ItemSlot
extends TextureButton

var texture_active := preload("res://ui/hotbar/assets/itemSlotActive.png")
var slot_index := -1  # identify hotbar location

@onready var icon: TextureRect = $Icon


func setup() -> void:
	var item := ItemManager.inventory[slot_index]
	if item:
		icon.texture = item.texture


func set_active() -> void:
	texture_normal = texture_active


func _button_pressed() -> void:
	ItemManager.active_slot_index = slot_index
	ItemManager.inventory_updated.emit()
