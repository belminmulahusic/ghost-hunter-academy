extends CanvasLayer

var use_texture := preload("res://ui/hotbar/assets/buttons/use_button.png")
var use_texture_pressed := preload("res://ui/hotbar/assets/buttons/use_button_pressed.png")
var place_texture := preload("res://ui/hotbar/assets/buttons/place_button.png")
var place_texture_pressed := preload("res://ui/hotbar/assets/buttons/place_button_pressed.png")
var pickup_texture := preload("res://ui/hotbar/assets/buttons/pickup_button.png")
var pickup_texture_pressed := preload("res://ui/hotbar/assets/buttons/pickup_button_pressed.png")

var last_slot := 0

var pickup_item: Array[PlaceItem] = []

@onready var container := $Hotbar/ItemSlotContainer
@onready var use_button: BetterButton = $Control/UseButton
@onready var run_button: BetterButton = $Control/RunButton
@onready var color_rect: ColorRect = $ColorRect


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	Global.virtual_joystick = $VirtualJoystick
	ItemManager.clear_inventory()
	Global.player_could_pickup.connect(_on_player_could_pickup)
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
			_update_hotbar()
		elif !pickup_item.is_empty():
			if (pickup_item.front() as PlaceItem).pickup():
				pickup_item.pop_front()


# empty and rebuild hotbar
func _update_hotbar() -> void:
	# remove ui scene of last active item
	if ItemManager.inventory[last_slot]:
		ItemManager.inventory[last_slot].teardown()
	last_slot = ItemManager.active_slot_index

	# remove all item slots
	_clear_hotbar()
	# add item slots
	for i in range(ItemManager.inventory_size):
		var slot: ItemSlot = Global.item_slot.instantiate()
		slot.slot_index = i
		container.add_child(slot)
		slot.setup()
		var item: Item = ItemManager.inventory[i]
		if i == ItemManager.active_slot_index:
			slot.set_active()
			if item != null:
				item.setup()
				if (
					item.type == ItemManager.ItemType.USEABLE
					and (not item.cooldown_time or item.cooldown_time.time_left <= 0)
				):
					use_button.texture_normal = use_texture
					use_button.texture_pressed = use_texture_pressed
					use_button.show()
				elif item.type == ItemManager.ItemType.PLACEABLE:
					use_button.texture_normal = place_texture
					use_button.texture_pressed = place_texture_pressed
					use_button.show()
			else:
				if !pickup_item.is_empty():
					use_button.texture_normal = pickup_texture
					use_button.texture_pressed = pickup_texture_pressed
					use_button.show()
				else:
					use_button.hide()


func _clear_hotbar() -> void:
	use_button.hide()
	while container.get_child_count() > 0:
		var child := container.get_child(0)
		container.remove_child(child)
		child.queue_free()


func _on_use_button_pressed() -> void:
	var item: Item = ItemManager.inventory[ItemManager.active_slot_index]
	if item:
		item.activate()
		_update_hotbar()
	elif !pickup_item.is_empty():
		if (pickup_item.front() as PlaceItem).pickup():
			pickup_item.pop_front()


func _on_ingame_menu_game_paused(paused: bool) -> void:
	if paused:
		color_rect.show()
	else:
		color_rect.hide()


func _on_run_button_toggled(is_toggled: bool) -> void:
	var event := InputEventAction.new()
	event.action = "move_run"
	event.pressed = is_toggled
	Input.parse_input_event(event)


func _on_player_could_pickup(can_pickup: bool, placed_item: PlaceItem) -> void:
	if can_pickup:
		pickup_item.push_back(placed_item)
	else:
		var item := pickup_item.find(placed_item)
		if item >= 0:
			pickup_item.remove_at(item)
	_update_hotbar()


func _on_player_running_ended() -> void:
	if run_button.button_pressed:
		run_button.emit_action()
