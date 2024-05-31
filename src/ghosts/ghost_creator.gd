class_name GhostCreator

var ghosts: Array


# Creates all the ghosts
func _init() -> void:
	var demon := Ghost.new("Dämon", 2, 1.3, Vector2(-8, -1))
	demon.is_emf5 = true
	demon.is_writing = true
	demon.exorcism_item = "Weihwasser"

	var bloody_mary := Ghost.new("Bloody Mary", 5, 2, Vector2(-7, -2))
	bloody_mary.is_emf5 = true
	bloody_mary.is_ouija = true
	demon.exorcism_item = "Magic Hand Mirror"

	var poltergeist := Ghost.new("Poltergeist", 3, 1, Vector2(0.5, 11))
	poltergeist.is_emf5 = true
	poltergeist.is_writing = true
	demon.exorcism_item = "Heiliges Kreuz"

	var banshee := Ghost.new("Banshee", 3, 1.4, Vector2(2, 9))
	banshee.is_emf5 = true
	banshee.is_writing = true
	banshee.is_ouija = true
	demon.exorcism_item = "Silberkugel"

	var kitsune := Ghost.new("Kitsune", 1, 1.2, Vector2(38, 46))
	kitsune.is_emf5 = true
	banshee.is_ouija = true
	demon.exorcism_item = "Talisman"

	ghosts.append(demon)
	ghosts.append(bloody_mary)
	ghosts.append(poltergeist)
	ghosts.append(banshee)
	ghosts.append(kitsune)


# Picks random ghost from list
func get_random_ghost() -> Ghost:
	var ghost: Ghost = ghosts[randi() % ghosts.size()]
	print("Choosing Ghost: %s" % ghost.name)
	return ghost
