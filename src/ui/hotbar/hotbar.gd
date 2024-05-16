extends HBoxContainer

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.

func _input(event: InputEvent) -> void:
	if event is InputEventKey:
		if event.is_action_pressed("item_next"):
			ItemSlot.setActive((ItemSlot.current_item_slot + 1) % 4)
		if event.is_action_pressed("item_prev"):
			ItemSlot.setActive((ItemSlot.current_item_slot - 1) % 4)

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass
