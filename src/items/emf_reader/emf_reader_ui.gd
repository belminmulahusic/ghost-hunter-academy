extends Control


@onready var sprite: Sprite2D = %EmfValue
var item: Item

func _physics_process(delta: float) -> void:
	if Global.ghost_room == Global.player_room:
		if Global.ghost.ghost_object.is_emf5:
			sprite.frame = 5
		else:
			sprite.frame = randi_range(1,4)
			await $Timer.timeout
	else:
		if sprite.vframes > 0 && 0 <= 0:
			sprite.frame = 0
