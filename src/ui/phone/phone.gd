class_name Phone
extends Control

const SCROLL_DELTA_THRESHOLT: float = 0.01

var current_app: Control
var evidence_helper: EvidenceHelper
var font_style: FontFile
var hud_node: GameHud
var ghost_descriptions: PackedStringArray
var scroll_delta: float = 0.0
var holy_cross := preload("res://items/exorcism_items/assets/holy_cross_32.png")
var holy_water := preload("res://items/exorcism_items/assets/holy_water_32.png")
var silver_bullet := preload("res://items/exorcism_items/assets/silver_bullet_32.png")
var talisman := preload("res://items/exorcism_items/assets/talisman_32.png")
var mirror := preload("res://items/exorcism_items/assets/mirror_32.png")
var controller_input : bool = false
var shop_selected_item_id : int
var shop_generated : bool = false
var wiki_generated : bool = false

@onready var homescreen: Control = $homescreen
@onready var home_button: TextureButtonPlus = $homebutton
@onready var evidence_app: Control = $notes
@onready var filtered_ghosts_con: VBoxContainer = $notes/ghostContainer/ghosts/FilteredGhosts
@onready var emf_filter_button: StateTextureButton =\
		$notes/evidenceContainer/evidences/EvidenceChecker/IsEMF5
@onready var freezing_filter_button: StateTextureButton =\
		$notes/evidenceContainer/evidences/EvidenceChecker/IsFreezing
@onready var heating_filter_button: StateTextureButton =\
		$notes/evidenceContainer/evidences/EvidenceChecker/IsHeating
@onready var writing_filter_button: StateTextureButton =\
		$notes/evidenceContainer/evidences/EvidenceChecker/IsWriting
@onready var quija_filter_button: StateTextureButton =\
		$notes/evidenceContainer/evidences/EvidenceChecker/IsQuija
@onready var wiki_app: Control = $wiki
@onready var shop_app: Control = $shop
@onready var stats_app: Control = $stats
@onready var shop_item_list : VBoxContainer = $shop/margin/ScrollContainer/items
@onready var shop_item_name : Label = $shop/item_overview/details/item_name
@onready var shop_item_icon : Sprite2D = $shop/item_overview/details/item_icon
@onready var shop_item_price : Label = $shop/item_overview/details/item_price
@onready var shop_item_description : Label = $shop/item_overview/details/item_description
@onready var shop_buy_button : ButtonPlus = $shop/item_overview/buy_button
@onready var shop_overview : Control = $shop/item_overview/details
@onready var wiki_menu: Control = $wiki/menu
@onready var wiki_overview: Control = $wiki/overview
@onready var wiki_ghosts: VBoxContainer = $wiki/menu/ghosts/ScrollContainer/GhostList
@onready var wiki_ghost_name: Label = $wiki/overview/exorcism/titles/history
@onready var wiki_ghost_item_name: Label = $wiki/overview/exorcism/titles/item_name
@onready var ghost_text: RichTextLabel = $wiki/overview/MarginContainer/text
@onready var item: Sprite2D = $wiki/overview/exorcism/item
@onready var wiki_menu_scroll_con: RichTextLabel = $wiki/overview/MarginContainer/text
@onready var animations: AnimationPlayer = $animations
@onready var shop_ap_count : Label = $shop/academy_points/count
@onready var stats_rounds_played : Label = $stats/con/scrollCon/vbox/stats/rounds_played
@onready var stats_wins : Label = $stats/con/scrollCon/vbox/stats/wins
@onready var stats_deaths : Label = $stats/con/scrollCon/vbox/stats/deaths
@onready var stats_ap_earned : Label = $stats/con/scrollCon/vbox/stats/ap_earned
@onready var stats_fastest_win : Label = $stats/con/scrollCon/vbox/stats/fastest_win
@onready var stats_total_playtime : Label = $stats/con/scrollCon/vbox/stats/total_playtime
@onready var settings_app: Control = $settings
@onready
var master_slider: HSliderPlus = (
	$settings/global/ScrollContainer/MarginContainer/VBoxContainer/sounds/setting_slider/master)
@onready
var sfx_slider: HSliderPlus = (
	$settings/global/ScrollContainer/MarginContainer/VBoxContainer/sounds/setting_slider/sfx)
@onready
var music_slider: HSliderPlus = (
	$settings/global/ScrollContainer/MarginContainer/VBoxContainer/sounds/setting_slider/music)
@onready
var ambient_slider: HSliderPlus = (
	$settings/global/ScrollContainer/MarginContainer/VBoxContainer/sounds/setting_slider/ambient)
@onready
var ui_sfx_slider: HSliderPlus = (
	$settings/global/ScrollContainer/MarginContainer/VBoxContainer/sounds/setting_slider/ui_sfx)
@onready
var joystick_left: CheckButtonPlus = (
	$settings/global/ScrollContainer/MarginContainer/VBoxContainer/controls/joystick_left)
@onready
var player_hints: CheckButtonPlus = (
	$settings/global/ScrollContainer/MarginContainer/VBoxContainer/controls/input_hints)
@onready
var player_help: CheckButtonPlus = (
	$settings/global/ScrollContainer/MarginContainer/VBoxContainer/controls/player_help)


func _ready() -> void:
	font_style = preload("res://items/thermometer/assets/superstar_memesbruh03.ttf")
	evidence_helper = EvidenceHelper.new()
	evidence_helper.filtered_ghosts_changed.connect(_on_filtered_ghosts_changed)
	evidence_helper.update_filter()
	evidence_app.hide()
	home_button.focus_neighbor_top = $homescreen/evidence.get_path()
	home_button.focus_neighbor_bottom = $homescreen/settings.get_path()
	home_button.focus_neighbor_right = $homescreen/shop.get_path()
	home_button.focus_neighbor_left = $homescreen/evidence.get_path()
	home_button.focus_next = $homescreen/evidence.get_path()
	home_button.focus_previous = $homescreen/shop.get_path()
	#homescreen.show()
	current_app = homescreen
	ghost_descriptions = [""] # can be removed

	if !DisplayServer.is_touchscreen_available():
		for button : Control in get_tree().get_nodes_in_group("UI_buttons"):
			button.set_focus_mode(button.FOCUS_ALL)


func _unhandled_input(event: InputEvent) -> void:
	if event.is_action("ui_cancel") && self.visible && Input.is_action_just_pressed("ui_cancel"):
		if !home_button.has_focus():
			if home_button.focus_mode:
				home_button.grab_focus()
		elif current_app != homescreen:
			_on_homebutton_pressed()
		else:
			var action := InputEventAction.new()
			action.action = "phone"
			action.pressed = true
			Input.parse_input_event(action)

func _input(event: InputEvent) -> void:
	if event is InputEventScreenTouch:
		controller_input = false
		for button : Control in get_tree().get_nodes_in_group("UI_buttons"):
			button.set_focus_mode(button.FOCUS_NONE)

	if !controller_input:
		if event is InputEventJoypadButton:
			controller_input = true
			for button : Control in get_tree().get_nodes_in_group("UI_buttons"):
				button.set_focus_mode(button.FOCUS_ALL)
			if self.visible:
				home_button.grab_focus()


func _process(delta: float) -> void:
	if wiki_overview.visible && ghost_text.has_focus():
		if (
			scroll_delta > SCROLL_DELTA_THRESHOLT
			&& Input.get_action_strength("text_scroll_down") > 0.1
		):
			ghost_text.get_v_scroll_bar().value += 2
			scroll_delta = 0.0
		elif (
			scroll_delta > SCROLL_DELTA_THRESHOLT
			&& Input.get_action_strength("text_scroll_up") > 0.1
		):
			ghost_text.get_v_scroll_bar().value -= 2
			scroll_delta = 0.0
		else:
			scroll_delta += delta


func _on_restart_pressed() -> void:
	# breaks savegame node path
	Global.main_scene.load_level()


func _on_filtered_ghosts_changed(filtered_ghosts: Array[EvidenceHelper.GhostPossibility]) -> void:
	for child in filtered_ghosts_con.get_children():
		filtered_ghosts_con.remove_child(child)
		child.queue_free()
	for filter_ghost: EvidenceHelper.GhostPossibility in filtered_ghosts:
		var ghost_label := Label.new()
		ghost_label.name = filter_ghost.name + "Label"
		ghost_label.text = filter_ghost.name
		if filter_ghost.is_possible:
			ghost_label.show()
		else:
			ghost_label.hide()
		filtered_ghosts_con.add_child(ghost_label)


func _on_is_emf_5_pressed() -> void:
	match emf_filter_button.current_state:
		1:
			evidence_helper.add_evidence(EvidenceHelper.Evidence.IS_EMF5, true)
		2:
			evidence_helper.add_evidence(EvidenceHelper.Evidence.IS_EMF5, false)
		_:
			evidence_helper.remove_evidence(EvidenceHelper.Evidence.IS_EMF5)


func _on_is_freezing_pressed() -> void:
	match freezing_filter_button.current_state:
		1:
			evidence_helper.add_evidence(EvidenceHelper.Evidence.IS_FREEZING, true)
		2:
			evidence_helper.add_evidence(EvidenceHelper.Evidence.IS_FREEZING, false)
		_:
			evidence_helper.remove_evidence(EvidenceHelper.Evidence.IS_FREEZING)


func _on_is_heating_pressed() -> void:
	match heating_filter_button.current_state:
		1:
			evidence_helper.add_evidence(EvidenceHelper.Evidence.IS_HEATING, true)
		2:
			evidence_helper.add_evidence(EvidenceHelper.Evidence.IS_HEATING, false)
		_:
			evidence_helper.remove_evidence(EvidenceHelper.Evidence.IS_HEATING)


func _on_is_writing_pressed() -> void:
	match writing_filter_button.current_state:
		1:
			evidence_helper.add_evidence(EvidenceHelper.Evidence.IS_WRITING, true)
		2:
			evidence_helper.add_evidence(EvidenceHelper.Evidence.IS_WRITING, false)
		_:
			evidence_helper.remove_evidence(EvidenceHelper.Evidence.IS_WRITING)


func _on_is_quija_pressed() -> void:
	match quija_filter_button.current_state:
		1:
			evidence_helper.add_evidence(EvidenceHelper.Evidence.IS_OUIJA, true)
		2:
			evidence_helper.add_evidence(EvidenceHelper.Evidence.IS_OUIJA, false)
		_:
			evidence_helper.remove_evidence(EvidenceHelper.Evidence.IS_OUIJA)


func _on_homebutton_pressed() -> void:
	if current_app && current_app != homescreen:
		current_app.hide()
		current_app = homescreen
	home_button.focus_neighbor_top = $homescreen/evidence.get_path()
	home_button.focus_neighbor_bottom = $homescreen/settings.get_path()
	home_button.focus_neighbor_right = $homescreen/shop.get_path()
	home_button.focus_neighbor_left = $homescreen/evidence.get_path()
	home_button.focus_next = $homescreen/evidence.get_path()
	home_button.focus_previous = $homescreen/shop.get_path()
	homescreen.show()
	if home_button.focus_mode:
		home_button.grab_focus()


func _on_evidence_pressed() -> void:
	current_app = evidence_app
	homescreen.hide()
	home_button.focus_neighbor_top = NodePath("")
	home_button.focus_neighbor_bottom = NodePath("")
	home_button.focus_neighbor_right = NodePath("")
	home_button.focus_neighbor_left = (
		$notes/evidenceContainer/evidences/EvidenceChecker/IsEMF5.get_path()
	)
	home_button.focus_next = $notes/evidenceContainer/evidences/EvidenceChecker/IsEMF5.get_path()
	home_button.focus_previous = NodePath("")
	current_app.show()
	if home_button.focus_mode:
		home_button.grab_focus()


func _on_wiki_pressed() -> void:
	current_app = wiki_app
	homescreen.hide()
	home_button.focus_neighbor_top = NodePath("")
	home_button.focus_neighbor_bottom = NodePath("")
	home_button.focus_neighbor_right = NodePath("")
	home_button.focus_neighbor_left = wiki_ghosts.get_child(0).get_path()
	home_button.focus_next = wiki_ghosts.get_child(0).get_path()
	home_button.focus_previous = NodePath("")
	current_app.show()
	if home_button.focus_mode:
		home_button.grab_focus()


func _on_back_pressed() -> void:
	wiki_overview.hide()
	home_button.focus_neighbor_top = NodePath("")
	home_button.focus_neighbor_bottom = NodePath("")
	home_button.focus_neighbor_right = NodePath("")
	home_button.focus_neighbor_left = wiki_ghosts.get_child(0).get_path()
	home_button.focus_next = wiki_ghosts.get_child(0).get_path()
	home_button.focus_previous = NodePath("")
	if home_button.focus_mode:
		home_button.grab_focus()
	wiki_menu.show()


func ghost_page(ghost_name: String, text: String, texture: Resource, item_name: String) -> void:
	wiki_menu_scroll_con.scroll_to_line(0)
	wiki_menu.hide()
	wiki_overview.show()
	ghost_text.clear()
	ghost_text.add_text(text)
	item.texture = texture
	wiki_ghost_item_name.text = item_name
	wiki_ghost_name.text = ghost_name
	item.global_scale = Vector2(3, 3)


func _on_animations_animation_finished(anim_name: StringName) -> void:
	if anim_name == "close":
		hud_node.hide_phone()
	hud_node.phone_animation_finished = true


func _on_animations_animation_started(_anim_name: StringName) -> void:
	hud_node.phone_animation_finished = false


func _on_settings_pressed() -> void:
	current_app = settings_app
	homescreen.hide()
	home_button.focus_neighbor_top = NodePath("")
	home_button.focus_neighbor_bottom = NodePath("")
	home_button.focus_neighbor_right = NodePath("")
	home_button.focus_neighbor_left = (
		$settings/global/ScrollContainer/MarginContainer/VBoxContainer/sounds/setting_slider/master
		. get_path()
	)
	home_button.focus_next = (
		$settings/global/ScrollContainer/MarginContainer/VBoxContainer/sounds/setting_slider/master
		. get_path()
	)
	home_button.focus_previous = NodePath("")
	current_app.show()
	if home_button.focus_mode:
		home_button.grab_focus()


func _on_visibility_changed() -> void:
	if home_button && self.visible:
		if home_button.focus_mode:
			home_button.grab_focus()


func _on_overview_visibility_changed() -> void:
	if home_button && wiki_overview.visible:
		home_button.focus_neighbor_top = NodePath("")
		home_button.focus_neighbor_bottom = NodePath("")
		home_button.focus_neighbor_right = NodePath("")
		home_button.focus_neighbor_left = ghost_text.get_path()
		home_button.focus_next = ghost_text.get_path()
		home_button.focus_previous = NodePath("")
		if home_button.focus_mode:
			home_button.grab_focus()


func _on_master_value_changed(value: float) -> void:
	Global.sound.play_ui_feedback("Master")
	Settings.master_volume = value
	Settings.volume_master_setting_changed.emit()


func _on_sfx_value_changed(value: float) -> void:
	Global.sound.play_ui_feedback("SFX")
	Settings.sfx_volume = value
	Settings.volume_sfx_setting_changed.emit()


func _on_ambient_value_changed(value: float) -> void:
	Global.sound.play_ui_feedback("Ambient")
	Settings.ambient_volume = value
	Settings.volume_ambient_setting_changed.emit()


func _on_music_value_changed(value: float) -> void:
	Global.sound.play_ui_feedback("BGM")
	Settings.bgm_volume = value
	Settings.volume_bgm_setting_changed.emit()


func _on_ui_sfx_value_changed(value: float) -> void:
	Global.sound.play_ui_feedback("UI_SFX")
	Settings.ui_sfx_volume = value
	Settings.volume_ui_sfx_setting_changed.emit()


func _on_joystick_left_toggled(toggled_on: bool) -> void:
	Settings.left_oriented = toggled_on
	Settings.left_oriented_setting_changed.emit()


func _on_input_hints_toggled(toggled_on: bool) -> void:
	Settings.show_keybindings = toggled_on
	Settings.player_hint_setting_changed.emit()


func _on_player_help_toggled(toggled_on: bool) -> void:
	Settings.show_player_help = toggled_on
	Settings.player_help_setting_changed.emit()


func _on_settings_visibility_changed() -> void:
	master_slider.value = Settings.master_volume
	sfx_slider.value = Settings.sfx_volume
	music_slider.value = Settings.bgm_volume
	ambient_slider.value = Settings.ambient_volume
	ui_sfx_slider.value = Settings.ui_sfx_volume
	joystick_left.button_pressed = Settings.left_oriented
	player_help.button_pressed = Settings.show_player_help
	player_hints.button_pressed = Settings.show_keybindings


func _on_mainmenu_pressed() -> void:
	Global.main_scene.load_main_menu()


func _on_shop_pressed() -> void:
	current_app = shop_app
	homescreen.hide()
	current_app.show()
	if home_button.focus_mode:
		home_button.grab_focus()
	home_button.focus_neighbor_top = NodePath("")
	home_button.focus_neighbor_bottom = NodePath("")
	home_button.focus_neighbor_right = NodePath("")
	home_button.focus_neighbor_left = shop_buy_button.get_path()
	home_button.focus_next = shop_buy_button.get_path()
	home_button.focus_previous = NodePath("")


func _on_shop_visibility_changed() -> void:
	update_ap_counter()
	if shop_selected_item_id <= 0:
		shop_overview.hide()

func generate_shop() -> void:
	for child in shop_item_list.get_children():
		child.queue_free()
	var shop_items := Global.shop.shop_items

	var counter : int = 0
	for shop_item in shop_items:
		var item_button : ButtonPlus = ButtonPlus.new()
		item_button.name = "button" + str(counter)
		item_button.text = shop_item.item.name
		shop_item_list.add_child(item_button)
		item_button.add_to_group("UI_buttons")

# Needed for fluent controller support on mobile
		if !DisplayServer.is_touchscreen_available():
			item_button.set_focus_mode(item_button.FOCUS_ALL)
		else:
			item_button.set_focus_mode(item_button.FOCUS_NONE)

		item_button.connect("pressed", Callable(self, "_on_shop_item_selected").bind(shop_item))
		item_button.connect("pressed", Callable(item_button, "_on_pressed"))
		item_button.connect("focus_entered", Callable(item_button, "_on_focus_entered"))
		item_button.connect("mouse_entered", Callable(item_button, "_on_mouse_entered"))
		counter += 1


	var count : int = 0
	var item_count : int = shop_item_list.get_child_count()
	for child : ButtonPlus in shop_item_list.get_children():
		if count == 0:
			child.focus_neighbor_top = shop_item_list.get_child(item_count - 1).get_path()
		else:
			child.focus_neighbor_top = shop_item_list.get_child(count - 1).get_path()

		if (count == shop_item_list.get_child_count() - 1):
			child.focus_neighbor_bottom = shop_item_list.get_child(0).get_path()
		else:
			child.focus_neighbor_bottom = shop_item_list.get_child(count + 1).get_path()
		count += 1
		child.focus_neighbor_right = shop_buy_button.get_path()
		child.focus_neighbor_left = home_button.get_path()

	shop_buy_button.focus_neighbor_left = shop_item_list.get_child(0).get_path()
	shop_buy_button.focus_neighbor_right = home_button.get_path()

func _on_shop_item_selected(data : ShopItemData) -> void:
	shop_overview.show()
	shop_selected_item_id = data.item.id
	shop_item_name.text = data.item.name
	shop_item_icon.texture = data.item.texture
	shop_item_description.text = data.item.description
	shop_item_price.text = str(data.price)
	check_shop_button()


func _on_buy_button_pressed() -> void:
	if shop_selected_item_id >= 0:
		Global.shop.buy(shop_selected_item_id)
	update_ap_counter()
	check_shop_button()


func update_ap_counter() -> void:
	if Global.player:
		var new_count : String = str(Global.player.academy_points.value)
		shop_ap_count.text = new_count

func check_shop_button() -> void:
	if Global.shop.can_buy(shop_selected_item_id):
		shop_buy_button.disabled = false
		shop_item_price.add_theme_color_override("font_color", Color(0, 255, 0))
	else:
		shop_buy_button.disabled = true
		shop_item_price.add_theme_color_override("font_color", Color(220, 0, 0))


func _on_homescreen_visibility_changed() -> void:
	if !shop_generated:
		shop_generated = true
		generate_shop()
	if !wiki_generated:
		wiki_generated = true
		generate_wiki()


func _on_stats_visibility_changed() -> void:
	stats_rounds_played.text = Global.player.stats.get_rounds_played()
	stats_wins.text = Global.player.stats.get_wins()
	stats_deaths.text = Global.player.stats.get_loses()
	stats_fastest_win.text = Global.player.stats.get_personal_best()
	stats_total_playtime.text = Global.player.stats.get_total_time_played()
	stats_ap_earned.text = Global.player.stats.get_ap_earned()


func _on_stats_pressed() -> void:
	current_app = stats_app
	homescreen.hide()
	home_button.focus_neighbor_top = NodePath("")
	home_button.focus_neighbor_bottom = NodePath("")
	home_button.focus_neighbor_right = NodePath("")
	home_button.focus_neighbor_left = NodePath("")
	home_button.focus_next = NodePath("")
	home_button.focus_previous = NodePath("")
	current_app.show()
	if home_button.focus_mode:
		home_button.grab_focus()


func generate_wiki () -> void:
	for child in wiki_ghosts.get_children():
		child.queue_free()
	var ghost_list := Global.ghost.ghosts


	for ghost in ghost_list:
		var ghost_button : ButtonPlus = ButtonPlus.new()
		ghost_button.name = ghost.name
		ghost_button.text = ghost.name
		ghost_button.flat = true
		wiki_ghosts.add_child(ghost_button)
		ghost_button.add_to_group("UI_buttons")

# Needed for fluent controller support on mobile
		if !DisplayServer.is_touchscreen_available():
			ghost_button.set_focus_mode(ghost_button.FOCUS_ALL)
		else:
			ghost_button.set_focus_mode(ghost_button.FOCUS_NONE)

		ghost_button.connect("pressed", Callable(self, "_on_ghost_pressed").bind(ghost))
		ghost_button.connect("pressed", Callable(ghost_button, "_on_pressed"))
		ghost_button.connect("focus_entered", Callable(ghost_button, "_on_focus_entered"))
		ghost_button.connect("mouse_entered", Callable(ghost_button, "_on_mouse_entered"))

	var count : int = 0
	var item_count : int = wiki_ghosts.get_child_count()
	for child : ButtonPlus in wiki_ghosts.get_children():
		if count == 0:
			child.focus_neighbor_top = wiki_ghosts.get_child(item_count - 1).get_path()
		else:
			child.focus_neighbor_top = wiki_ghosts.get_child(count - 1).get_path()

		if (count == wiki_ghosts.get_child_count() - 1):
			child.focus_neighbor_bottom = wiki_ghosts.get_child(0).get_path()
		else:
			child.focus_neighbor_bottom = wiki_ghosts.get_child(count + 1).get_path()
		count += 1
		child.focus_neighbor_right = home_button.get_path()
		child.focus_neighbor_left = home_button.get_path()


func _on_ghost_pressed(ghost: GhostData) -> void:
	for exorcism_item in Global.items:
		if exorcism_item.id == ghost.exorcism_item:
			ghost_page(ghost.name, ghost.description, exorcism_item.texture, exorcism_item.name)
			break
