class_name CharacterCreator
extends CanvasLayer

# entries in enum have to be named after available animations in anim player
enum AvailabelAnims {
	IDLE_FRONT = 0, IDLE_RIGHT = 1, IDLE_BACK = 2, IDLE_LEFT = 3
}

var current_anim: AvailabelAnims = AvailabelAnims.IDLE_FRONT

var type_lables: Array[Label] = []
var type_sprites: Array[Sprite2D] = []

var skin_helper := SkinHelper.new()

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

# anim selection
@onready var anim_label: Label =\
		$MarginContainer/HBoxContainer/VBoxContainer/PanelContainer2/GridContainer/AnimLabel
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

	_sync_current_assets()

	save_button.grab_focus()
	var anim_name: String = AvailabelAnims.keys()[current_anim]
	anim_label.text = anim_name.to_lower().replace("_"," ")
	anim_player.play(anim_name.to_lower())


func _sync_type_asset(type: SkinHelper.SpriteType) -> void:
	skin_helper.set_type_asset(type)
	if type == SkinHelper.SpriteType.ACCESSORIES:
		if skin_helper.type_index[type] == 0:
			type_sprites[type].texture = null
		else:
			type_sprites[type].texture =\
					load(skin_helper.TYPE_PATHS[type] + skin_helper.type_asset_path[type])
		type_lables[type].text = skin_helper.TYPE_TEXTS[type] % [skin_helper.type_index[type],\
				skin_helper.available_type_count[type]]
		return
	type_sprites[type].texture = load(skin_helper.TYPE_PATHS[type] + skin_helper.type_asset_path[type])
	type_lables[type].text = skin_helper.TYPE_TEXTS[type] % [skin_helper.type_index[type] + 1,\
			skin_helper.available_type_count[type]]


func _sync_current_assets() -> void:
	var type: SkinHelper.SpriteType = SkinHelper.SpriteType.BODY
	while type != SkinHelper.SpriteType.NONE:
		_sync_type_asset(type)
		type = SkinHelper.next_sprite_type_value(type)


func _on_back_button_pressed() -> void:
	Global.main_scene.load_main_menu()


func _on_save_button_pressed() -> void:
	skin_helper.save_to_file()


func _on_body_prev_pressed() -> void:
	skin_helper.type_prev_asset(SkinHelper.SpriteType.BODY)
	_sync_type_asset(SkinHelper.SpriteType.BODY)


func _on_body_next_pressed() -> void:
	skin_helper.type_next_asset(SkinHelper.SpriteType.BODY)
	_sync_type_asset(SkinHelper.SpriteType.BODY)


func _on_eyes_prev_pressed() -> void:
	skin_helper.type_prev_asset(SkinHelper.SpriteType.EYES)
	_sync_type_asset(SkinHelper.SpriteType.EYES)


func _on_eyes_next_pressed() -> void:
	skin_helper.type_next_asset(SkinHelper.SpriteType.EYES)
	_sync_type_asset(SkinHelper.SpriteType.EYES)


func _on_outfit_prev_pressed() -> void:
	skin_helper.type_prev_asset(SkinHelper.SpriteType.OUTFIT)
	_sync_type_asset(SkinHelper.SpriteType.OUTFIT)


func _on_outfit_next_pressed() -> void:
	skin_helper.type_next_asset(SkinHelper.SpriteType.OUTFIT)
	_sync_type_asset(SkinHelper.SpriteType.OUTFIT)


func _on_hairstyle_prev_pressed() -> void:
	skin_helper.type_prev_asset(SkinHelper.SpriteType.HAIRSTYLE)
	_sync_type_asset(SkinHelper.SpriteType.HAIRSTYLE)


func _on_hairstyle_next_pressed() -> void:
	skin_helper.type_next_asset(SkinHelper.SpriteType.HAIRSTYLE)
	_sync_type_asset(SkinHelper.SpriteType.HAIRSTYLE)


func _on_accessories_prev_pressed() -> void:
	skin_helper.type_prev_asset(SkinHelper.SpriteType.ACCESSORIES)
	_sync_type_asset(SkinHelper.SpriteType.ACCESSORIES)


func _on_accessories_next_pressed() -> void:
	skin_helper.type_next_asset(SkinHelper.SpriteType.ACCESSORIES)
	_sync_type_asset(SkinHelper.SpriteType.ACCESSORIES)


func _on_anim_prev_pressed() -> void:
	if current_anim == AvailabelAnims.values().front():
		current_anim = AvailabelAnims.values().back()
	else:
		current_anim = AvailabelAnims.values()[current_anim - 1]
	var anim_name: String = AvailabelAnims.keys()[current_anim]
	anim_label.text = anim_name.to_lower().replace("_"," ")
	anim_player.play(anim_name.to_lower())


func _on_anim_next_pressed() -> void:
	if current_anim == AvailabelAnims.values().back():
		current_anim = AvailabelAnims.values().front()
	else:
		current_anim = AvailabelAnims.values()[current_anim + 1]
	var anim_name: String = AvailabelAnims.keys()[current_anim]
	anim_label.text = anim_name.to_lower().replace("_"," ")
	anim_player.play(anim_name.to_lower())
