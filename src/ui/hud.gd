extends CanvasLayer

@onready var container := $Hotbar/ItemSlotContainer
@onready var use_button: TextureButton = $UseButton

var use_texture := preload("res://ui/hotbar/assets/buttons/use_button.png")
var use_texture_pressed := preload("res://ui/hotbar/assets/buttons/use_button_pressed.png")
var place_texture := preload("res://ui/hotbar/assets/buttons/place_button.png")
var place_texture_pressed := preload("res://ui/hotbar/assets/buttons/place_button_pressed.png")

var last_slot := 0

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	ItemManager.clear_inventory()
	Global.endurance_status = $EnduranceStatus
	Global.item_hud = $ActiveItemHud
	var _x := ItemManager.inventory_updated.connect(_update_hotbar)
	_update_hotbar()

func _input(event: InputEvent) -> void:
	if event.is_action_pressed("item_next"):
		ItemManager.active_slot_index = (ItemManager.active_slot_index + 1) % 4
		_update_hotbar()
	if event.is_action_pressed("item_prev"):
		ItemManager.active_slot_index = (ItemManager.active_slot_index + 4 - 1) % 4
		_update_hotbar()
	if event.is_action_pressed("use_item"):
		var item := ItemManager.inventory[ItemManager.active_slot_index]
		if item:
			item.activate()

# empty and rebuild hotbar
func _update_hotbar() -> void:
	# remove ui scene of last active item
	if ItemManager.inventory[last_slot]:
		ItemManager.inventory[last_slot].teardown()
	last_slot = ItemManager.active_slot_index
	
	# remove all item slots
	_clear_hotbar()
	ItemManager.inventory_button_updated.emit()
	# add item slots
	for i in range(ItemManager.inventory_size):
		var slot: ItemSlot = Global.item_slot.instantiate()
		slot.slot_index = i
		container.add_child(slot)
		slot.setup()
		var item := ItemManager.inventory[i]
		if i == ItemManager.active_slot_index:
			slot.set_active()
			if item != null:
				item.setup()
				if item.type == ItemManager.ItemType.USEABLE:
					use_button.texture_normal = use_texture
					use_button.texture_pressed = use_texture_pressed
					use_button.show()
				if item.type == ItemManager.ItemType.PLACEABLE:
					use_button.texture_normal = place_texture
					use_button.texture_pressed = place_texture_pressed
					use_button.show()
		
func _clear_hotbar() -> void:
	use_button.hide()
	while container.get_child_count() > 0:
		var child := container.get_child(0)
		container.remove_child(child)
		child.queue_free()


func _on_use_button_pressed() -> void:
	var item := ItemManager.inventory[ItemManager.active_slot_index]
	if item:
		item.activate()


func _on_ingame_menu_game_paused(paused: bool) -> void:
	if paused:
		$ColorRect.show()
	else:
		$ColorRect.hide()
