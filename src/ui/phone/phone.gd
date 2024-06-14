class_name Phone
extends Node2D

var current_app : Control
var evidence_helper: EvidenceHelper


@onready var homescreen : Control = $homescreen
@onready var evidence_app := $notes
@onready var filtered_ghosts_con: VBoxContainer = $notes/ghosts/FilteredGhosts


func _ready() -> void:
	evidence_helper = EvidenceHelper.new()
	evidence_helper.filtered_ghosts_changed.connect(_on_filtered_ghosts_changed)
	evidence_app.hide()
	homescreen.show()
	current_app = homescreen



func _on_restart_pressed() -> void:
	get_tree().reload_current_scene()


func _on_evidence_pressed() -> void:
	current_app = evidence_app
	homescreen.hide()
	current_app.show()



func _on_filtered_ghosts_changed(filtered_ghosts: Array[EvidenceHelper.GhostPossibility]) -> void:
	for child in filtered_ghosts_con.get_children():
		filtered_ghosts_con.remove_child(child)
		child.queue_free()
	for filter_ghost: EvidenceHelper.GhostPossibility in filtered_ghosts:
		var ghost_label := Label.new()
		ghost_label.name = filter_ghost.name + "Label"
		ghost_label.text = filter_ghost.name
		ghost_label.add_theme_font_override("Superstar",\
				preload("res://items/thermometer/assets/superstar_memesbruh03.ttf"))
		ghost_label.add_theme_font_size_override("Superstar", 16)
		if filter_ghost.is_possible:
			ghost_label.add_theme_color_override("font_color", Color(0.0,1.0,0.0,1.0))
		else:
			ghost_label.add_theme_color_override("font_color", Color(1.0,0.0,0.0,1.0))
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
