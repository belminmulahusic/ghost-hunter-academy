extends Control

@onready var container := $HBoxContainer/ItemSlotContainer
@onready var use_button := $HBoxContainer/UseButton
@onready var place_button := $HBoxContainer/PlaceButton

var last_slot := 0

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	ItemManager.inventory_updated.connect(_update_hotbar)
	_update_hotbar()

func _input(event: InputEvent) -> void:
	if event.is_action_pressed("item_next"):
		ItemManager.active_slot_index = (ItemManager.active_slot_index + 1) % 4
		_update_hotbar()
	if event.is_action_pressed("item_prev"):
		ItemManager.active_slot_index = (ItemManager.active_slot_index + 4 - 1) % 4
		_update_hotbar()


func _update_hotbar() -> void:
	if ItemManager.inventory[last_slot]:
		ItemManager.inventory[last_slot].teardown()
	last_slot = ItemManager.active_slot_index
	
	clear_hotbar()
	for i in range(ItemManager.inventory_size):
		var slot: ItemSlot = Global.item_slot.instantiate()
		slot.slot_index = i
		container.add_child(slot)
		var item := ItemManager.inventory[i]
		if item != null:
			slot.set_item(item)
		if i == ItemManager.active_slot_index:
			slot.set_active()
		if i == ItemManager.active_slot_index and item != null:
			item.setup()
			if item.type == ItemManager.ItemType.USEABLE:
				use_button.show()
			if item.type == ItemManager.ItemType.PLACEABLE:
				place_button.show()
		
func clear_hotbar() -> void:
	use_button.hide()
	place_button.hide()
	while container.get_child_count() > 0:
		var child := container.get_child(0)
		container.remove_child(child)
		child.queue_free()


func _on_use_button_pressed() -> void:
	var item := ItemManager.inventory[ItemManager.active_slot_index]
	if item:
		item.activate()


func _on_place_button_pressed() -> void:
	pass # Replace with function body.
