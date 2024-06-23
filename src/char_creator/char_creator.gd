class_name CharacterCreator
extends CanvasLayer

# entries in enum have to be named after available animations in anim player
enum AvailabelAnims {
	IDLE_FRONT = 0, IDLE_RIGHT = 1, IDLE_BACK = 2, IDLE_LEFT = 3
}

var current_anim: AvailabelAnims = AvailabelAnims.IDLE_FRONT

var type_lables: Array[Label] = []
var type_sprites: Array[Sprite2D] = []


var skin_helper: SkinHelper

# sprite elements
@onready var player_body: Sprite2D =\
		$MarginCon/HBoxCon/CenterContainer/Container/Skeleton/Body
@onready var player_eyes: Sprite2D =\
		$MarginCon/HBoxCon/CenterContainer/Container/Skeleton/Eyes
@onready var player_outfit: Sprite2D =\
		$MarginCon/HBoxCon/CenterContainer/Container/Skeleton/Outfit
@onready var player_hairstyle: Sprite2D =\
		$MarginCon/HBoxCon/CenterContainer/Container/Skeleton/Hairstyle
@onready var player_accessories: Sprite2D =\
		$MarginCon/HBoxCon/CenterContainer/Container/Skeleton/Accessories

@onready var anim_player: AnimationPlayer =\
		$MarginCon/HBoxCon/CenterContainer/Container/AnimPlayer
# currency elements
@onready var currency_label: Label =\
		$MarginCon/HBoxCon/VBoxCon/HBoxCon/CurrencyPanel/HBoxCon/CurrencyLabel
# anim selection
@onready var anim_label: Label =\
		$MarginCon/HBoxCon/VBoxCon/HBoxCon/AnimPanel/AnimGrid/AnimLabel
# selection ui body
@onready var next_body_button: TextureButton =\
		$MarginCon/HBoxCon/VBoxCon/SkinPanel/SkinGrid/BodyNext
@onready var prev_body_button: TextureButton =\
		$MarginCon/HBoxCon/VBoxCon/SkinPanel/SkinGrid/BodyPrev
@onready var body_status_label: Label =\
		$MarginCon/HBoxCon/VBoxCon/SkinPanel/SkinGrid/BodyStatusLabel
@onready var body_buy_button: Button =\
		$MarginCon/HBoxCon/VBoxCon/SkinPanel/SkinGrid/BuyCon/BodyBuy
# selection ui eyes
@onready var next_eyes_button: TextureButton =\
		$MarginCon/HBoxCon/VBoxCon/SkinPanel/SkinGrid/EyesNext
@onready var prev_eyes_button: TextureButton =\
		$MarginCon/HBoxCon/VBoxCon/SkinPanel/SkinGrid/EyesPrev
@onready var eyes_status_label: Label =\
		$MarginCon/HBoxCon/VBoxCon/SkinPanel/SkinGrid/EyesStatusLabel
@onready var eyes_buy_button: Button =\
		$MarginCon/HBoxCon/VBoxCon/SkinPanel/SkinGrid/BuyCon2/EyesBuy
# selection ui outfit
@onready var next_outfit_button: TextureButton =\
		$MarginCon/HBoxCon/VBoxCon/SkinPanel/SkinGrid/OutfitNext
@onready var prev_outfit_button: TextureButton =\
		$MarginCon/HBoxCon/VBoxCon/SkinPanel/SkinGrid/OutfitPrev
@onready var outfit_status_label: Label =\
		$MarginCon/HBoxCon/VBoxCon/SkinPanel/SkinGrid/OutfitStatusLabel
@onready var outfit_buy_button: Button =\
		$MarginCon/HBoxCon/VBoxCon/SkinPanel/SkinGrid/BuyCon3/OutfitBuy
# selection ui hairstyle
@onready var next_hairstyle_button: TextureButton =\
		$MarginCon/HBoxCon/VBoxCon/SkinPanel/SkinGrid/HairstyleNext
@onready var prev_hairstyle_button: TextureButton =\
		$MarginCon/HBoxCon/VBoxCon/SkinPanel/SkinGrid/HairstylePrev
@onready var hairstyle_status_label: Label =\
		$MarginCon/HBoxCon/VBoxCon/SkinPanel/SkinGrid/HairstyleStatusLabel
@onready var hairstyle_buy_button: Button =\
		$MarginCon/HBoxCon/VBoxCon/SkinPanel/SkinGrid/BuyCon4/HairstyleBuy
# selection ui accessories
@onready var next_accessories_button: TextureButton =\
		$MarginCon/HBoxCon/VBoxCon/SkinPanel/SkinGrid/AccessoriesNext
@onready var prev_accessories_button: TextureButton =\
		$MarginCon/HBoxCon/VBoxCon/SkinPanel/SkinGrid/AccessoriesPrev
@onready var accessories_status_label: Label =\
		$MarginCon/HBoxCon/VBoxCon/SkinPanel/SkinGrid/AccessoriesStatusLabel
@onready var accessories_buy_button: Button =\
		$MarginCon/HBoxCon/VBoxCon/SkinPanel/SkinGrid/BuyCon5/AccessoriesBuy

@onready var buy_all_button: Button =\
		$MarginCon/HBoxCon/VBoxCon/VBoxContainer/HBoxContainer/BuyAll
@onready var save_button: Button =\
		$MarginCon/HBoxCon/VBoxCon/VBoxContainer/HBoxContainer/SaveButton
@onready var back_button: TextureButton =\
		$MarginCon/HBoxCon/VBoxCon/VBoxContainer/BackButton

@onready var academy_points: AcademyPoints = $AcademyPoints

func _ready() -> void:
	skin_helper = SkinHelper.new(academy_points)
	skin_helper.academy_points.value = 1000
	skin_helper.changed_skin_availability.connect(_on_skin_availability_changed)
	Global.academy_points_updated.connect(_on_academy_points_changed)
	Global.load_game.emit()
	Global.save_game.emit()
	Global.load_game.emit()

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
			type_sprites[type].texture = load(skin_helper.SKIN_PATH +\
							skin_helper.type_asset_path[type])
		type_lables[type].text = skin_helper.TYPE_TEXTS[type] % [skin_helper.type_index[type],\
				skin_helper.available_type_count[type]]
		return
	type_sprites[type].texture = load(skin_helper.SKIN_PATH +\
			skin_helper.type_asset_path[type])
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


func _change_button_availability(button: Button, type: SkinHelper.SpriteType) ->\
		SkinHelper.SkinAvailability:
	var availibility := skin_helper.check_availability(type)
	match availibility:
		SkinHelper.SkinAvailability.BOUGHT:
			button.disabled = true
			button.text = "Bought"
		SkinHelper.SkinAvailability.NOT_AFFORDABLE:
			button.disabled = true
			button.text = "Buy: %3dAP" % skin_helper.TYPE_PRICES[type]
		SkinHelper.SkinAvailability.AFFORDABLE:
			button.disabled = false
			button.text = "Buy: %3dAP" % skin_helper.TYPE_PRICES[type]
	return availibility


func _on_skin_availability_changed() -> void:
	currency_label.text = "%dAP" % skin_helper.get_currency_amount()
	var overall_cost := 0
	var type: SkinHelper.SpriteType = SkinHelper.SpriteType.BODY
	while type != SkinHelper.SpriteType.NONE:
		var availibility := SkinHelper.SkinAvailability.AFFORDABLE
		match type:
			SkinHelper.SpriteType.BODY:
				availibility = _change_button_availability(body_buy_button, type)
			SkinHelper.SpriteType.EYES:
				availibility = _change_button_availability(eyes_buy_button, type)
			SkinHelper.SpriteType.OUTFIT:
				availibility = _change_button_availability(outfit_buy_button, type)
			SkinHelper.SpriteType.HAIRSTYLE:
				availibility = _change_button_availability(hairstyle_buy_button, type)
			SkinHelper.SpriteType.ACCESSORIES:
				availibility = _change_button_availability(accessories_buy_button, type)

		if availibility != SkinHelper.SkinAvailability.BOUGHT:
			overall_cost += skin_helper.TYPE_PRICES[type]
		type = SkinHelper.next_sprite_type_value(type)

	match skin_helper.can_buy_all_type_skins():
		SkinHelper.SkinAvailability.BOUGHT:
			buy_all_button.disabled = true
			buy_all_button.text = "Bought"
		SkinHelper.SkinAvailability.NOT_AFFORDABLE:
			buy_all_button.disabled = true
			buy_all_button.text = "Buy all: %3dAP" % overall_cost
		SkinHelper.SkinAvailability.AFFORDABLE:
			buy_all_button.disabled = false
			buy_all_button.text = "Buy all: %3dAP" % overall_cost


func _on_body_buy_pressed() -> void:
	skin_helper.buy_type_skin(SkinHelper.SpriteType.BODY)


func _on_eyes_buy_pressed() -> void:
	skin_helper.buy_type_skin(SkinHelper.SpriteType.EYES)


func _on_outfit_buy_pressed() -> void:
	skin_helper.buy_type_skin(SkinHelper.SpriteType.OUTFIT)


func _on_hairstyle_buy_pressed() -> void:
	skin_helper.buy_type_skin(SkinHelper.SpriteType.HAIRSTYLE)


func _on_accessories_buy_pressed() -> void:
	skin_helper.buy_type_skin(SkinHelper.SpriteType.ACCESSORIES)


func _on_buy_all_pressed() -> void:
	skin_helper.buy_all_type_skins()


func _on_academy_points_changed() -> void:
	currency_label.text = "%dAP" % skin_helper.get_currency_amount()
	Global.save_game.emit()
