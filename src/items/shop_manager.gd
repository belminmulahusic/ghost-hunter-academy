class_name ShopManager
extends Node

@export var shop_items: Array[ShopItemData]
@export var delivery_time: float

var delivery_queue: Array[Item] = []

@onready var delivery_timer: Timer = $DeliveryTimer

func _ready() -> void:
	Global.item_bought.connect(buy)
	delivery_timer.wait_time = delivery_time


func can_buy(id: int) -> bool:
	var shop_item: ShopItemData = (
		shop_items.filter(func(item: ShopItemData) -> bool: return item.item.id == id).front()
		as ShopItemData
	)
	return Global.player.academy_points.value >= shop_item.price

func buy(id: int) -> void:
	var shop_item: ShopItemData = (
		shop_items.filter(func(item: ShopItemData) -> bool: return item.item.id == id).front()
		as ShopItemData
	)

	if Global.player.academy_points.sub(shop_item.price):
		delivery_queue.append(shop_item.item.data_to_item())
		if delivery_timer.is_stopped():
			delivery_timer.start()


func _on_delivery_timer_timeout() -> void:
	while not delivery_queue.is_empty():
		Global.player.backpack.add_item_to_first_free_slot(delivery_queue.pop_front() as Item)

	Global.save_game.emit()
	# play sfx
	Global.show_help_text.emit(OverlayMessage.new("Your delivery arrived!", 10))
