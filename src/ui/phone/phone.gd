class_name Phone
extends Node2D

var current_app : Control
var evidence_helper: EvidenceHelper
var font_style : FontFile
var hud_node : GameHud


@onready var homescreen : Control = $homescreen
@onready var evidence_app : Control = $notes
@onready var filtered_ghosts_con: VBoxContainer = $notes/ghosts/FilteredGhosts
@onready var wiki_app : Control = $wiki
@onready var wiki_menu : Control = $wiki/menu
@onready var wiki_overview : Control = $wiki/overview
@onready var ghost_text : RichTextLabel = $wiki/overview/text
@onready var item : Sprite2D = $wiki/overview/exorcism/item
@onready var wiki_menu_scroll_con : RichTextLabel = $wiki/overview/text
@onready var animations : AnimationPlayer = $animations


func _ready() -> void:
	font_style = preload("res://items/thermometer/assets/superstar_memesbruh03.ttf")
	evidence_helper = EvidenceHelper.new()
	evidence_helper.filtered_ghosts_changed.connect(_on_filtered_ghosts_changed)
	evidence_helper.update_filter()
	evidence_app.hide()
	homescreen.show()
	current_app = homescreen



func _on_restart_pressed() -> void:
	get_tree().reload_current_scene()


func _on_filtered_ghosts_changed(filtered_ghosts: Array[EvidenceHelper.GhostPossibility]) -> void:
	for child in filtered_ghosts_con.get_children():
		filtered_ghosts_con.remove_child(child)
		child.queue_free()
	for filter_ghost: EvidenceHelper.GhostPossibility in filtered_ghosts:
		var ghost_label := Label.new()
		ghost_label.name = filter_ghost.name + "Label"
		ghost_label.text = filter_ghost.name
		ghost_label.add_theme_font_override("font",\
				font_style)
		ghost_label.add_theme_font_size_override("font", 16)
		if filter_ghost.is_possible:
			ghost_label.add_theme_color_override("font_color", Color(233, 233, 233))
			ghost_label.show()
		else:
			ghost_label.hide()
		filtered_ghosts_con.add_child(ghost_label)


func _on_is_emf_5_toggled(toggled_on: bool) -> void:
	if toggled_on:
		evidence_helper.add_evidence(EvidenceHelper.Evidence.IS_EMF5)
	else:
		evidence_helper.remove_evidence(EvidenceHelper.Evidence.IS_EMF5)
func _on_is_freezing_toggled(toggled_on: bool) -> void:
	if toggled_on:
		evidence_helper.add_evidence(EvidenceHelper.Evidence.IS_FREEZING)
	else:
		evidence_helper.remove_evidence(EvidenceHelper.Evidence.IS_FREEZING)
func _on_is_heating_toggled(toggled_on: bool) -> void:
	if toggled_on:
		evidence_helper.add_evidence(EvidenceHelper.Evidence.IS_HEATING)
	else:
		evidence_helper.remove_evidence(EvidenceHelper.Evidence.IS_HEATING)
func _on_is_writing_toggled(toggled_on: bool) -> void:
	if toggled_on:
		evidence_helper.add_evidence(EvidenceHelper.Evidence.IS_WRITING)
	else:
		evidence_helper.remove_evidence(EvidenceHelper.Evidence.IS_WRITING)
func _on_is_uv_toggled(toggled_on: bool) -> void:
	if toggled_on:
		evidence_helper.add_evidence(EvidenceHelper.Evidence.IS_UV)
	else:
		evidence_helper.remove_evidence(EvidenceHelper.Evidence.IS_UV)
func _on_is_quija_toggled(toggled_on: bool) -> void:
	if toggled_on:
		evidence_helper.add_evidence(EvidenceHelper.Evidence.IS_OUIJA)
	else:
		evidence_helper.remove_evidence(EvidenceHelper.Evidence.IS_OUIJA)


func _on_homebutton_pressed() -> void:
	if current_app != homescreen:
		current_app.hide()
	homescreen.show()


func _on_evidence_pressed() -> void:
	current_app = evidence_app
	homescreen.hide()
	current_app.show()


func _on_wiki_pressed() -> void:
	current_app = wiki_app
	homescreen.hide()
	current_app.show()


func _on_back_pressed() -> void:
	wiki_overview.hide()
	wiki_menu.show()


func ghost_page(text : String, texture : Resource) -> void:
	wiki_menu_scroll_con.scroll_to_line(0)
	wiki_menu.hide()
	wiki_overview.show()
	ghost_text.clear()
	ghost_text.add_text(text)
	item.texture = texture
	item.global_scale = Vector2(3, 3)

func _on_demon_pressed() -> void:
	ghost_page("The Demon lowers the room's temperature, enveloping the air with an unsettling chill. "
			   +"With a spectral hand, the Demon inscribes ominous messages in the ghost book, revealing his malevolent intentions.",
			   load("res://items/exorcism_items/assets/holy_water_32.png"))

func _on_kitsune_pressed() -> void:
	ghost_page("Legends whisper of a playful spirit that traverses realms with mischievous intent, "
			   +"casting a vibrant aura wherever she roams. Her mystical presence brings an otherworldly warmth "
			   +"that envelops the air, a testament to her supernatural abilities.",
			   load("res://items/exorcism_items/assets/talisman_32.png"))

func _on_poltergeist_pressed() -> void:
	ghost_page("An ancient soul twisted by unrest, the Poltergeist exists between worlds, "
			   +"a spectral enigma shrouded in mystery and malevolence. The very air crackles with unseen "
			   +"energy when it is near, hinting at the powerful disturbances it causes.",
			   load("res://items/exorcism_items/assets/holy_cross_32.png"))

func _on_bloody_mary_pressed() -> void:
	ghost_page("Once a vengeful spirit bound by a tragic past, Bloody Mary now roams the cold shadows, "
			   +"her icy presence a testament to her sorrow and rage. Emerging from the darkness, Bloody "
			   +"Mary’s visage is a haunting reminder of the tormented soul seeking retribution for her tragic end.",
			   load("res://items/exorcism_items/assets/mirror_32.png"))

func _on_banshee_pressed() -> void:
	ghost_page("The Banshee, a spectral harbinger of sorrow, drifts through realms with a mournful cry "
			   +"that bridges the divide between life and death. Known for her eerie presence, the Banshee "
			   +"writes names into the ghost book, her mournful cries echoing tales of impending doom.",
			   load("res://items/exorcism_items/assets/silver_bullet_32.png"))



func _on_animations_animation_finished(anim_name: StringName) -> void:
	if anim_name == "close":
		hud_node.hide_phone()
	hud_node.phone_animation_finished = true


func _on_animations_animation_started(_anim_name: StringName) -> void:
	hud_node.phone_animation_finished = false
