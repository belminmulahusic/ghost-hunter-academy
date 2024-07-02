class_name ShopItemData
extends Resource

@export var item: ItemData
@export var price: int


func _init(_item: ItemData = null, _price: int = 0) -> void:
    self.item = _item
    self.price = _price
