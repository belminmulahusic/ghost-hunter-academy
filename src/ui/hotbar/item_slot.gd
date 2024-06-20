class_name ItemSlot
extends TextureButton

var texture_active := preload("res://ui/hotbar/assets/item_slot_active.png")
var slot_index := -1  # identify hotbar location

@onready var icon: TextureRect = $Icon
@onready var cooldown_checker: Timer = $CooldownChecker
@onready var texture_progress_bar: TextureProgressBar = $TextureProgressBar


func setup() -> void:
	var item := ItemManager.inventory[slot_index]
	if item:
		icon.texture = item.texture
		if item.effect is ExorcismEffect and ItemManager.is_on_exorcism_cooldown():
			start_cooldown()


func set_active() -> void:
	texture_normal = texture_active


func _button_pressed() -> void:
	ItemManager.active_slot_index = slot_index
	ItemManager.inventory_updated.emit()


func start_cooldown() -> void:
	var item: Item = ItemManager.inventory[slot_index]
	if item and ItemManager.exorcism_cooldown_time:
		texture_progress_bar.max_value = item.max_cooldown
		texture_progress_bar.value = ItemManager.exorcism_cooldown_time.time_left
		cooldown_checker.start()


func _on_cooldown_checker_timeout() -> void:
	var item: Item = ItemManager.inventory[slot_index]
	if item and ItemManager.exorcism_cooldown_time:
		texture_progress_bar.value = ItemManager.exorcism_cooldown_time.time_left
		if ItemManager.exorcism_cooldown_time.time_left > 0:
			cooldown_checker.start()
		else:
			if !Global.is_hiding:
				ItemManager.inventory_updated.emit()
