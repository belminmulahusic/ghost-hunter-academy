class_name CharacterCreator
extends CanvasLayer


enum SpriteType {BODY = 0, EYES = 1, OUTFIT = 2, HAIRSTYLE = 3, ACCESSORIES = 4, NONE = 5}

# DON'T PUT MORE VALUES IN THIS ARRAY THAN THE ENUM HAS
const TYPE_PATHS: Array[String] = [
	"res://player/assets/Bodies/",
	"res://player/assets/Eyes/",
	"res://player/assets/Outfits/",
	"res://player/assets/Hairstyles/",
	"res://player/assets/Accessories/"
]
const TYPE_TEXTS: Array[String] = [
	"Body: %d/%d",
	"Eyes: %d/%d",
	"Outfit: %d/%d",
	"Hairstyle: %d/%d",
	"Accessory: %d/%d"
]

var available_type_count: Array[int] = [0, 0, 0, 0, 0]
var type_index: Array[int] = [0, 0, 0, 0, 0]
var type_asset_path: Array[String] = ["", "", "", "", ""]

var type_files: Array[PackedStringArray] = []

var type_lables: Array[Label] = []
var type_sprites: Array[Sprite2D] = []

# sprite elements
@onready var player_body: Sprite2D =\
		$MarginContainer/HBoxContainer/VBoxContainer/CenterContainer/Container/Skeleton/Body
@onready var player_eyes: Sprite2D =\
		$MarginContainer/HBoxContainer/VBoxContainer/CenterContainer/Container/Skeleton/Eyes
@onready var player_outfit: Sprite2D =\
		$MarginContainer/HBoxContainer/VBoxContainer/CenterContainer/Container/Skeleton/Outfit
@onready var player_hairstyle: Sprite2D =\
		$MarginContainer/HBoxContainer/VBoxContainer/CenterContainer/Container/Skeleton/Hairstyle
@onready var player_accessories: Sprite2D =\
		$MarginContainer/HBoxContainer/VBoxContainer/CenterContainer/Container/Skeleton/Accessories

@onready var anim_player: AnimationPlayer =\
		$MarginContainer/HBoxContainer/VBoxContainer/CenterContainer/Container/AnimPlayer

# selection ui body
@onready var next_body_button: TextureButton =\
		$MarginContainer/HBoxContainer/VBoxContainer/PanelContainer/GridContainer/BodyNext
@onready var prev_body_button: TextureButton =\
		$MarginContainer/HBoxContainer/VBoxContainer/PanelContainer/GridContainer/BodyPrev
@onready var body_status_label: Label =\
		$MarginContainer/HBoxContainer/VBoxContainer/PanelContainer/GridContainer/BodyStatusLabel
# selection ui eyes
@onready var next_eyes_button: TextureButton =\
		$MarginContainer/HBoxContainer/VBoxContainer/PanelContainer/GridContainer/EyesNext
@onready var prev_eyes_button: TextureButton =\
		$MarginContainer/HBoxContainer/VBoxContainer/PanelContainer/GridContainer/EyesPrev
@onready var eyes_status_label: Label =\
		$MarginContainer/HBoxContainer/VBoxContainer/PanelContainer/GridContainer/EyesStatusLabel
# selection ui outfit
@onready var next_outfit_button: TextureButton =\
		$MarginContainer/HBoxContainer/VBoxContainer/PanelContainer/GridContainer/OutfitNext
@onready var prev_outfit_button: TextureButton =\
		$MarginContainer/HBoxContainer/VBoxContainer/PanelContainer/GridContainer/OutfitPrev
@onready var outfit_status_label: Label =\
		$MarginContainer/HBoxContainer/VBoxContainer/PanelContainer/GridContainer/OutfitStatusLabel
# selection ui hairstyle
@onready var next_hairstyle_button: TextureButton =\
		$MarginContainer/HBoxContainer/VBoxContainer/PanelContainer/GridContainer/HairstyleNext
@onready var prev_hairstyle_button: TextureButton =\
		$MarginContainer/HBoxContainer/VBoxContainer/PanelContainer/GridContainer/HairstylePrev
@onready var hairstyle_status_label: Label =\
		$MarginContainer/HBoxContainer/VBoxContainer/PanelContainer/GridContainer/HairstyleStatusLabel
# selection ui accessories
@onready var next_accessories_button: TextureButton =\
		$MarginContainer/HBoxContainer/VBoxContainer/PanelContainer/GridContainer/AccessoriesNext
@onready var prev_accessories_button: TextureButton =\
		$MarginContainer/HBoxContainer/VBoxContainer/PanelContainer/GridContainer/AccessoriesPrev
@onready var accessories_status_label: Label =\
		$MarginContainer/HBoxContainer/VBoxContainer/PanelContainer/GridContainer/AccessoriesStatusLabel

@onready var save_button: TextureButton =\
		$MarginContainer/HBoxContainer/VBoxContainer/VBoxContainer/SaveButton
@onready var back_button: TextureButton =\
		$MarginContainer/HBoxContainer/VBoxContainer/VBoxContainer/BackButton

func _ready() -> void:
	type_lables.append(body_status_label)
	type_lables.append(eyes_status_label)
	type_lables.append(outfit_status_label)
	type_lables.append(hairstyle_status_label)
	type_lables.append(accessories_status_label)

	type_sprites.append(player_body)
	type_sprites.append(player_eyes)
	type_sprites.append(player_outfit)
	type_sprites.append(player_hairstyle)
	type_sprites.append(player_accessories)

	var type: SpriteType = SpriteType.BODY
	while type != SpriteType.NONE:
		if !DirAccess.dir_exists_absolute(TYPE_PATHS[type]):
			continue
		# better filtering through get_files()
		var files := DirAccess.get_files_at(TYPE_PATHS[type])
		type_files.append(files)
		type = _next_sprite_type_value(type)

	type = SpriteType.BODY
	for dir in type_files:
		for file in dir:
			if file.ends_with(".import"):
				dir.remove_at(dir.find(file))
		available_type_count[type] = dir.size()
		type_index[type] = 0
		type = _next_sprite_type_value(type)
	_set_current_assets()
	save_button.grab_focus()
	anim_player.play("idle_front")


func _next_sprite_type_value(value: SpriteType) -> SpriteType:
	match value:
		SpriteType.BODY:
			return SpriteType.EYES
		SpriteType.EYES:
			return SpriteType.OUTFIT
		SpriteType.OUTFIT:
			return SpriteType.HAIRSTYLE
		SpriteType.HAIRSTYLE:
			return SpriteType.ACCESSORIES
		_:
			return SpriteType.NONE


func _set_type_asset(type: SpriteType) -> void:
	if type == SpriteType.ACCESSORIES:
		if type_index[type] == 0:
			type_asset_path[type] = ""
			type_sprites[type].texture = null
		else:
			type_asset_path[type] = type_files[type][type_index[type] - 1]
			type_sprites[type].texture = load(TYPE_PATHS[type] + type_asset_path[type])
		type_lables[type].text = TYPE_TEXTS[type] % [type_index[type], available_type_count[type]]
		return
	type_asset_path[type] = type_files[type][type_index[type]]
	type_sprites[type].texture = load(TYPE_PATHS[type] + type_asset_path[type])
	type_lables[type].text = TYPE_TEXTS[type] % [type_index[type] + 1, available_type_count[type]]


func _set_current_assets() -> void:
	var type: SpriteType = SpriteType.BODY
	while type != SpriteType.NONE:
		_set_type_asset(type)
		type = _next_sprite_type_value(type)


func type_next_asset(type: SpriteType) -> void:
	if type == SpriteType.ACCESSORIES:
		if type_index[type] < available_type_count[type]:
			type_index[type] += 1
		else:
			type_index[type] = 0
	else:
		if type_index[type] + 1 < available_type_count[type]:
			type_index[type] += 1
		else:
			type_index[type] = 0
	_set_type_asset(type)


func type_prev_asset(type: SpriteType) -> void:
	if type == SpriteType.ACCESSORIES:
		if type_index[type] > 0:
			type_index[type] -= 1
		else:
			type_index[type] = available_type_count[type]
	else:
		if type_index[type] > 0:
			type_index[type] -= 1
		else:
			type_index[type] = available_type_count[type] - 1
	_set_type_asset(type)


func _on_back_button_pressed() -> void:
	Global.main_scene.load_main_menu()


func _on_save_button_pressed() -> void:
	pass # Replace with function body.


func _on_body_prev_pressed() -> void:
	type_prev_asset(SpriteType.BODY)


func _on_body_next_pressed() -> void:
	type_next_asset(SpriteType.BODY)


func _on_eyes_prev_pressed() -> void:
	type_prev_asset(SpriteType.EYES)


func _on_eyes_next_pressed() -> void:
	type_next_asset(SpriteType.EYES)


func _on_outfit_prev_pressed() -> void:
	type_prev_asset(SpriteType.OUTFIT)


func _on_outfit_next_pressed() -> void:
	type_next_asset(SpriteType.OUTFIT)


func _on_hairstyle_prev_pressed() -> void:
	type_prev_asset(SpriteType.HAIRSTYLE)


func _on_hairstyle_next_pressed() -> void:
	type_next_asset(SpriteType.HAIRSTYLE)


func _on_accessories_prev_pressed() -> void:
	type_prev_asset(SpriteType.ACCESSORIES)


func _on_accessories_next_pressed() -> void:
	type_next_asset(SpriteType.ACCESSORIES)
