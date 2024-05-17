class_name ItemSlot extends TextureButton

static var is_first_init: bool = false
static var texture: Texture2D
static var texture_active: Texture2D
var item_slot_number: int

static var current_item_slot: int = 0
# a list that can be used from every instance of item_slot
static var all_item_slots: Array = []

func _ready() -> void:
	# preloades assets for better performance
	texture_active = preload("res://ui/hotbar/assets/itemSlotActive.png")
	texture = preload("res://ui/hotbar/assets/itemSlot.png")
	if not is_first_init:
		texture_normal = texture_active
		is_first_init = true
	item_slot_number = all_item_slots.size()
	# appends every item_slot that is created to a list
	all_item_slots.append(self)
	self.pressed.connect(self._button_pressed)

# Set item
func set_item(texture: Texture2D) -> void:
	$"../item".texture = texture
	
func _button_pressed() -> void:
	setActive(item_slot_number)

static func setActive(number: int) -> void:
	# Resets active items_slot to default state
	all_item_slots[current_item_slot].texture_normal = texture
	current_item_slot = number
	# Sets currently clicked item_slot to active
	all_item_slots[current_item_slot].texture_normal = texture_active

func _process(delta: float) -> void:
	pass
