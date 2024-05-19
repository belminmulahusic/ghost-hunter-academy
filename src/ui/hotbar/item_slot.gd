extends TextureButton
class_name ItemSlot

@onready var icon := $Icon

var texture_active := 	preload("res://ui/hotbar/assets/itemSlotActive.png")
var slot_index := -1
var item: Item

	
func set_item(new_item: Item) -> void:
	item = new_item
	icon.texture = new_item.texture

func set_active() -> void:
	texture_normal = texture_active
	
func _button_pressed() -> void:
	ItemManager.active_slot_index = slot_index
	ItemManager.inventory_updated.emit()
