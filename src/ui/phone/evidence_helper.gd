class_name EvidenceHelper

class GhostPossibility:
	var name: String = "Name vergessen!"
	var is_possible: bool = true

class EvidenceState:
	var type: Evidence
	var is_possible: bool = true
	
	func _init(evidence: Evidence, possible: bool) -> void:
		self.type = evidence
		self.is_possible = possible

signal filtered_ghosts_changed(filtered_ghosts: Array[GhostPossibility])

enum Evidence {IS_EMF5, IS_FREEZING, IS_HEATING, IS_WRITING, IS_UV, IS_OUIJA}

var ghost_list: Array[Ghost] = []
var checked_evidence: Array[EvidenceState] = []
var filtered_ghosts: Array[GhostPossibility] = []

func _init() -> void:
	var ghost_creator := GhostCreator.new()
	ghost_list = ghost_creator.ghosts.duplicate(true)


func update_filter() -> void:
	filtered_ghosts_changed.emit(_get_ghosts_filtered())

func add_evidence(evidence: Evidence, is_possible: bool) -> void:
	for e: EvidenceState in checked_evidence:
		if e.type == evidence:
			if e.is_possible != is_possible:
				e.is_possible = is_possible
				filtered_ghosts_changed.emit(_get_ghosts_filtered())
			return

	checked_evidence.push_back(EvidenceState.new(evidence, is_possible))
	filtered_ghosts_changed.emit(_get_ghosts_filtered())

func remove_evidence(evidence: Evidence) -> void:
	for e: EvidenceState in checked_evidence:
		if e.type == evidence:
			checked_evidence.erase(e)
	filtered_ghosts_changed.emit(_get_ghosts_filtered())

func get_checked_evidence() -> Array[EvidenceState]:
	return checked_evidence.duplicate()

func _get_ghosts_filtered() -> Array[GhostPossibility]:
	filtered_ghosts.clear()
	for ghost: Ghost in ghost_list:
		var filter_ghost := GhostPossibility.new()
		filter_ghost.name = ghost.name
		for evidence: EvidenceState in checked_evidence:
			match evidence.type:
				Evidence.IS_EMF5:
					if ghost.is_emf5 != evidence.is_possible:
						filter_ghost.is_possible = false
						break
				Evidence.IS_FREEZING:
					if ghost.is_freezing != evidence.is_possible:
						filter_ghost.is_possible = false
						break
				Evidence.IS_HEATING:
					if ghost.is_heating != evidence.is_possible:
						filter_ghost.is_possible = false
						break
				Evidence.IS_WRITING:
					if ghost.is_writing != evidence.is_possible:
						filter_ghost.is_possible = false
						break
				Evidence.IS_UV:
					if ghost.is_uv != evidence.is_possible:
						filter_ghost.is_possible = false
						break
				Evidence.IS_OUIJA:
					if ghost.is_ouija != evidence.is_possible:
						filter_ghost.is_possible = false
						break
		filtered_ghosts.push_back(filter_ghost)
	return filtered_ghosts
