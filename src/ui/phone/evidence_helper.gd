class_name EvidenceHelper

class GhostPossibility:
	var name: String = "Name vergessen!"
	var is_possible: bool = true

signal filtered_ghosts_changed(filtered_ghosts: Array[GhostPossibility])

enum Evidence {IS_EMF5, IS_FREEZING, IS_HEATING, IS_WRITING, IS_UV, IS_OUIJA}

var ghost_list: Array[Ghost] = []
var checked_evidence: Array[Evidence] = []
var filtered_ghosts: Array[GhostPossibility] = []

func _init() -> void:
	var ghost_creator := GhostCreator.new()
	ghost_list = ghost_creator.ghosts.duplicate(true)



func update_filter() -> void:
	filtered_ghosts_changed.emit(_get_ghosts_filtered())

func add_evidence(evidence: Evidence) -> void:
	if checked_evidence.find(evidence) < 0:
		checked_evidence.push_back(evidence)
		filtered_ghosts_changed.emit(_get_ghosts_filtered())

func remove_evidence(evidence: Evidence) -> void:
	checked_evidence.erase(evidence)
	filtered_ghosts_changed.emit(_get_ghosts_filtered())

func get_checked_evidence() -> Array[Evidence]:
	return checked_evidence.duplicate()

func _get_ghosts_filtered() -> Array[GhostPossibility]:
	filtered_ghosts.clear()
	for ghost: Ghost in ghost_list:
		var filter_ghost := GhostPossibility.new()
		filter_ghost.name = ghost.name
		for evidence: Evidence in checked_evidence:
			match evidence:
				Evidence.IS_EMF5:
					if !ghost.is_emf5:
						filter_ghost.is_possible = false
						break
				Evidence.IS_FREEZING:
					if !ghost.is_freezing:
						filter_ghost.is_possible = false
						break
				Evidence.IS_HEATING:
					if !ghost.is_heating:
						filter_ghost.is_possible = false
						break
				Evidence.IS_WRITING:
					if !ghost.is_writing:
						filter_ghost.is_possible = false
						break
				Evidence.IS_UV:
					if !ghost.is_uv:
						filter_ghost.is_possible = false
						break
				Evidence.IS_OUIJA:
					if !ghost.is_ouija:
						filter_ghost.is_possible = false
						break
		filtered_ghosts.push_back(filter_ghost)
	return filtered_ghosts
