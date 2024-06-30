class_name StateTextureButton
extends TextureButtonPlus


@export var state_textures: Array[Texture2D]
@export var start_state: int = 0

var max_state: int = 0
var current_state: int = 0


func _init() -> void:
	self.pressed.connect(_on_pressed_logic)


func _ready() -> void:
	if start_state < 0 || start_state >= state_textures.size():
		push_error("ERROR: no states defined for StateTextureButton")
		state_textures.push_back(preload("res://ui/phone/assets/unchecked_disabled.svg"))
		start_state = 0
	max_state = state_textures.size()
	current_state = start_state


func _on_pressed_logic() -> void:
	current_state = (current_state + 1) % max_state
	var next_texture: int = (current_state + 1) % max_state
	self.texture_pressed = state_textures[next_texture]
	self.texture_normal = state_textures[current_state]
