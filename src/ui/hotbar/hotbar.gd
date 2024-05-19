extends Control

@onready var container := $ItemSlotContainer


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
	clear_hotbar()
	for i in range(ItemManager.inventory_size):
		var slot: ItemSlot = Global.item_slot.instantiate()
		slot.slot_index = i
		container.add_child(slot)
		if i == ItemManager.active_slot_index:
			slot.set_active()
		var item := ItemManager.inventory[i]
		if item != null:
			slot.set_item(item)
		
func clear_hotbar() -> void:
	while container.get_child_count() > 0:
		var child := container.get_child(0)
		container.remove_child(child)
		child.queue_free()

