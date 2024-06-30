class_name GhostCreator


var ghosts: Array[Ghost] = []


# Creates all the ghosts
func _init() -> void:
	var demon := Ghost.new("Demon", 2, 1.3, Vector2(-8, -1))
	demon.is_emf5 = true
	demon.is_writing = true
	demon.exorcism_item = 105

	var bloody_mary := Ghost.new("Bloody Mary", 5, 2, Vector2(-7, -2))
	bloody_mary.is_emf5 = true
	bloody_mary.exorcism_item = 109

	var gespenst := Ghost.new("Gespenst", 2 , 1.5, Vector2(-9, -4))
	gespenst.is_ouija = true
	gespenst.is_writing = true
	gespenst.exorcism_item = 108

	var schattengeist := Ghost.new("Shadow", 5, 1.3, Vector2(-5, -1))
	schattengeist.is_writing = true
	schattengeist.exorcism_item = 106

	var poltergeist := Ghost.new("Poltergeist", 3, 1, Vector2(1, 13))
	poltergeist.is_emf5 = true
	poltergeist.exorcism_item = 106

	var wichtel := Ghost.new("Wichtel",2, 1.1, Vector2(4, 10))
	wichtel.is_ouija = true
	wichtel.is_emf5 = true
	wichtel.exorcism_item = 107

	var banshee := Ghost.new("Banshee", 3, 1.4, Vector2(2, 9))
	banshee.is_emf5 = true
	banshee.is_writing = true
	banshee.exorcism_item = 107

	var kitsune := Ghost.new("Kitsune", 1, 1.2, Vector2(38, 46))
	kitsune.is_emf5 = true
	kitsune.exorcism_item = 108

	var hell_rider:= Ghost.new("Hell Rider", 4, 1.7, Vector2(41, 48))
	hell_rider.is_ouija = true
	hell_rider.is_emf5 = true
	hell_rider.exorcism_item = 105

	ghosts.append(demon)
	ghosts.append(bloody_mary)
	ghosts.append(poltergeist)
	ghosts.append(banshee)
	ghosts.append(kitsune)
	ghosts.append(wichtel)
	ghosts.append(hell_rider)
	ghosts.append(gespenst)
	ghosts.append(schattengeist)

# Picks random ghost from list
func get_random_ghost() -> Ghost:
	if ghosts.is_empty():
		return null
	var ghost: Ghost = ghosts[randi() % ghosts.size()]
	if OS.is_debug_build():
		print("Choosing Ghost: %s" % ghost.name)
	return ghost
