class_name SkinHelper
extends Node


signal changed_skin_availability

enum SpriteType {BODY = 0, EYES = 1, OUTFIT = 2, HAIRSTYLE = 3, ACCESSORIES = 4, NONE = 5}

enum SkinAvailability {AFFORDABLE = 0, BOUGHT = 1, NOT_AFFORDABLE = 2}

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
	"Outfit: %03d/%03d",
	"Hairstyle: %03d/%03d",
	"Accessory: %02d/%02d"
]
const TYPE_PRICES: Array[int] = [150, 50, 250, 100, 250]
const SKINS_FILE_PATH := "user://skins.cfg"

var config := ConfigFile.new()

var available_type_count: Array[int] = [0, 0, 0, 0, 0]
var type_index: Array[int] = [0, 0, 0, 0, 0]
var type_asset_path: Array[String] = ["", "", "", "", ""]

var type_files: Array[PackedStringArray] = []
var academy_points_tmp: int = 1000

func _init() -> void:
	var err := config.load(SKINS_FILE_PATH)
	if err != OK && err != ERR_FILE_NOT_FOUND:
		print("skins file error")
		return

	var type: SpriteType = SpriteType.BODY
	while type != SpriteType.NONE:
		if !DirAccess.dir_exists_absolute(TYPE_PATHS[type]):
			continue
		var files := DirAccess.get_files_at(TYPE_PATHS[type])
		type_files.append(files)
		type = SkinHelper.next_sprite_type_value(type)

	type = SpriteType.BODY
	for dir in type_files:
		for file in dir:
			if file.ends_with(".import"):
				dir.remove_at(dir.find(file))
		available_type_count[type] = dir.size()
		type_index[type] = 0
		set_type_asset(type)

		if _check_availability(type, academy_points_tmp) != SkinAvailability.BOUGHT:
			config.set_value("bought", str(SpriteType.keys()[type]), [type_asset_path[type]])

		type = SkinHelper.next_sprite_type_value(type)
	read_from_file()


static func next_sprite_type_value(value: SpriteType) -> SpriteType:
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


func _check_availability(type: SpriteType, ap: int) -> SkinAvailability:
	if !config.has_section("bought") || config.get_section_keys("bought")\
			.find(str(SpriteType.keys()[type])) == -1:
		config.set_value("bought", str(SpriteType.keys()[type]), [""])
		return SkinAvailability.NOT_AFFORDABLE
	else:
		var bought_skins: Array = config.get_value("bought", str(SpriteType.keys()[type]))
		var type_id: int = bought_skins.find(type_asset_path[type])
		if type_id == -1:
			if TYPE_PRICES[type] <= ap:
				return SkinAvailability.AFFORDABLE
			else:
				return SkinAvailability.NOT_AFFORDABLE
		else:
			return SkinAvailability.BOUGHT


func check_availability(type: SpriteType) -> SkinAvailability:
	return _check_availability(type, academy_points_tmp)


func set_type_asset(type: SpriteType) -> void:
	if type == SpriteType.ACCESSORIES:
		if type_index[type] == 0:
			type_asset_path[type] = ""
		else:
			type_asset_path[type] = type_files[type][type_index[type] - 1]
		changed_skin_availability.emit()
		return
	type_asset_path[type] = type_files[type][type_index[type]]
	changed_skin_availability.emit()


func set_current_assets() -> void:
	var type: SpriteType = SpriteType.BODY
	while type != SpriteType.NONE:
		set_type_asset(type)
		type = SkinHelper.next_sprite_type_value(type)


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
	set_type_asset(type)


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
	set_type_asset(type)


func buy_type_skin(type: SpriteType) -> void:
	match _check_availability(type, academy_points_tmp):
		SkinAvailability.AFFORDABLE:
			var bought_skins: Array = config.get_value("bought", str(SpriteType.keys()[type]))
			bought_skins.push_back(type_asset_path[type])
			config.set_value("bought", str(SpriteType.keys()[type]), bought_skins)
			academy_points_tmp -= TYPE_PRICES[type]
		_:
			return
	config.save(SKINS_FILE_PATH)
	changed_skin_availability.emit()


func can_buy_all_type_skins() -> SkinAvailability:
	var all_bought := true
	var ap_tmp := academy_points_tmp
	var type := SpriteType.BODY
	while type != SpriteType.NONE:
		match _check_availability(type, ap_tmp):
			SkinAvailability.NOT_AFFORDABLE:
				return SkinAvailability.NOT_AFFORDABLE
			SkinAvailability.AFFORDABLE:
				all_bought = false
				ap_tmp -= TYPE_PRICES[type]
			_:
				pass
		type = SkinHelper.next_sprite_type_value(type)
	if all_bought:
		return SkinAvailability.BOUGHT
	else:
		return SkinAvailability.AFFORDABLE


func buy_all_type_skins() -> void:
	if can_buy_all_type_skins() != SkinAvailability.AFFORDABLE:
		return
	var type := SpriteType.BODY
	while type != SpriteType.NONE:
		buy_type_skin(type)
		type = SkinHelper.next_sprite_type_value(type)


func save_to_file() -> void:
	var type: SpriteType = SpriteType.BODY
	while type != SpriteType.NONE:
		if _check_availability(type, academy_points_tmp) == SkinAvailability.BOUGHT:
			config.set_value("active", str(SpriteType.keys()[type]), type_asset_path[type])
		type = SkinHelper.next_sprite_type_value(type)
	config.save(SKINS_FILE_PATH)


func read_from_file() -> void:
	var type: SpriteType = SpriteType.BODY
	while type != SpriteType.NONE:
		if !config.has_section("active") || config.get_section_keys("active")\
				.find(str(SpriteType.keys()[type])) == -1:
			config.set_value("active", str(SpriteType.keys()[type]), type_asset_path[type])
		else:
			var type_id: int = type_files[type].find(config.get_value("active",\
					str(SpriteType.keys()[type])) as String)
			if type_id == -1:
				type_index[type] = 0
			elif type == SpriteType.ACCESSORIES:
				type_index[type] = type_id + 1
			else:
				type_index[type] = type_id
		set_type_asset(type)
		if _check_availability(type, academy_points_tmp) != SkinAvailability.BOUGHT:
			type_index[type] = 0
			set_type_asset(type)
			print("skins file error")
		type = SkinHelper.next_sprite_type_value(type)

func get_currency_amount() -> int:
	return academy_points_tmp
