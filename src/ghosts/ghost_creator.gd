class_name GhostCreator

var ghosts: Array

# Creates all the ghosts
func _init() -> void:
	var demon := Ghost.new("Demon", 2, 1.3, Vector2( - 8, -1))
	demon.is_emf5 = true
	demon.is_freezing = true
	demon.is_writing = true
	demon.exorcism_item = "Weihwasser"
	# TODO: remove
	demon.is_ouija = true

	var bloody_mary := Ghost.new("Bloody Mary", 0.8, 1, Vector2(2, 8))
	bloody_mary.is_emf5 = false
	bloody_mary.is_freezing = false
	bloody_mary.is_writing = false

	var poltergeist := Ghost.new("Poltergeist", 3, 1, Vector2(0.5, 11))
	poltergeist.is_emf5 = false
	poltergeist.is_freezing = false
	poltergeist.is_writing = false

	# Only 1 Ghost added to the list for consistency while testing
	ghosts.append(demon)

# Picks random ghost from list
func get_random_ghost() -> Ghost:
	return ghosts[randi() % ghosts.size()]
