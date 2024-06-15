class_name Backpack
extends Control

signal closed

var slot_scene :=  preload("res://ui/backpack/backpack_item_slot.tscn")
var hotbar_scene := preload("res://ui/backpack/backpack_hotbar_slot.tscn")

var hotbar_active := false

@onready var container: GridContainer = (
	$Background/MarginContainer/HBoxContainer/ScrollContainer/ItemSlotContainer)
@onready var scroll: ScrollContainer = $Background/MarginContainer/HBoxContainer/ScrollContainer
@onready var hotbar_container: HBoxContainer = $Hotbar/HBoxContainer
@onready var input_cooldown: Timer = $InputCooldown

func _ready() -> void:
	ItemManager.storage_updated.connect(_update)
	set_process_input(false)

func _input(event: InputEvent) -> void:
	if not input_cooldown.is_stopped():
		return

	if not hotbar_active:
		process_backpack(event)
	else:
		process_hotbar(event)

	if event.is_action_pressed("assign_hotbar_1"):
		input_cooldown.start()
		assign_item_to_hotbar(0)
	if event.is_action_pressed("assign_hotbar_2"):
		input_cooldown.start()
		assign_item_to_hotbar(1)
	if event.is_action_pressed("assign_hotbar_3"):
		input_cooldown.start()
		assign_item_to_hotbar(2)
	if event.is_action_pressed("assign_hotbar_4"):
		input_cooldown.start()
		assign_item_to_hotbar(3)

func process_backpack(event: InputEvent) -> void:
	if event.is_action_pressed("ui_down") or event.is_action_pressed("move_down"):
		input_cooldown.start()
		ItemManager.active_backpack_slot_index = (ItemManager.active_backpack_slot_index + 4) % (
				ItemManager.storage.size())
		_update()
	if event.is_action_pressed("ui_up") or event.is_action_pressed("move_up"):
		input_cooldown.start()
		ItemManager.active_backpack_slot_index = (ItemManager.storage.size() \
				+ ItemManager.active_backpack_slot_index - 4) % ItemManager.storage.size()
		_update()
	if event.is_action_pressed("ui_left") or event.is_action_pressed("move_left"):
		input_cooldown.start()
		ItemManager.active_backpack_slot_index = (ItemManager.storage.size() \
				+ ItemManager.active_backpack_slot_index - 1) % ItemManager.storage.size()
		_update()
	if event.is_action_pressed("ui_right") or event.is_action_pressed("move_right"):
		input_cooldown.start()
		ItemManager.active_backpack_slot_index = (ItemManager.active_backpack_slot_index + 1) % (
				ItemManager.storage.size())
		_update()

	if event.is_action_pressed("ui_cancel"):
		input_cooldown.start()
		closed.emit()

	if event.is_action_pressed("ui_accept"):
		input_cooldown.start()
		hotbar_active = true
		_update()

func process_hotbar(event: InputEvent) -> void:
	if event.is_action_pressed("ui_left") or event.is_action_pressed("move_left"):
		input_cooldown.start()
		ItemManager.active_slot_index = (ItemManager.inventory.size() \
				+ ItemManager.active_slot_index - 1) % ItemManager.inventory.size()
		_update()
	if event.is_action_pressed("ui_right") or event.is_action_pressed("move_right"):
		input_cooldown.start()
		ItemManager.active_slot_index = (ItemManager.active_slot_index + 1) % (
				ItemManager.inventory.size())
		_update()

	if event.is_action_pressed("ui_cancel"):
		input_cooldown.start()
		hotbar_active = false
		_update()

	if event.is_action_pressed("ui_accept"):
		input_cooldown.start()
		hotbar_active = false
		assign_item_to_hotbar(ItemManager.active_slot_index)

func assign_item_to_hotbar(slot: int) -> void:
	if ItemManager.inventory[slot] and ItemManager.inventory[slot].name == "Flashlight":
		Global.is_flashlight_on = false
	ItemManager.swap_item(slot)
	ItemManager.inventory_updated.emit()
	_update()

func _update() -> void:
	_clear()
	for i in range(ItemManager.storage.size()):
		var slot: BackpackItemSlot = slot_scene.instantiate()
		slot.slot_index = i
		container.add_child(slot)
		if not hotbar_active and i == ItemManager.active_backpack_slot_index:
			slot.set_active()
	for i in range(ItemManager.inventory.size()):
		var slot: BackpackHotbarSlot = hotbar_scene.instantiate()
		slot.slot_index = i
		slot.hotbar_pressed.connect(_on_hotbar_pressed)
		hotbar_container.add_child(slot)
		if hotbar_active and i == ItemManager.active_slot_index:
			slot.set_active()


func _clear() -> void:
	while container.get_child_count() > 0:
		var child := container.get_child(0)
		container.remove_child(child)
		child.queue_free()
	while hotbar_container.get_child_count() > 0:
		var child := hotbar_container.get_child(0)
		hotbar_container.remove_child(child)
		child.queue_free()

func _on_hotbar_pressed(slot: int) -> void:
	assign_item_to_hotbar(slot)


func _on_close_button_pressed() -> void:
	closed.emit()
