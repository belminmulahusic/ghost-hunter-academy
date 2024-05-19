extends Node2D
class_name Level

@onready var spawn: Marker2D = $Player_spawn

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	Global.player.position = spawn.position
	Global.player.show()
	
	
	var living_room : Room = Room.new(20.5, $Rooms/Livingroom/spawnpoint.position)
	add_room_ghost_spawns(living_room)
	
	var kitchen : Room = Room.new(18.2, $Rooms/Kitchen/spawnpoint.position)
	add_room_ghost_spawns(kitchen)
	
	var hallway : Room = Room.new(17.9, $Rooms/Hallway/spawnpoint.position)
	add_room_ghost_spawns(hallway)
	
	var garage : Room = Room.new(15, $Rooms/Garage/spawnpoint.position)
	add_room_ghost_spawns(garage)
		
	var master_bedroom : Room = Room.new(21.8, $Rooms/Masterbedroom/spawnpoint.position)
	add_room_ghost_spawns(master_bedroom)
	
	var bathroom : Room = Room.new(19, $Rooms/Bathroom/spawnpoint.position)
	add_room_ghost_spawns(bathroom)
	
	var kids_room : Room = Room.new(22, $Rooms/Kids_room/spawnpoint.position)
	add_room_ghost_spawns(hallway)
	
	var storage_room : Room = Room.new(20.1, $Rooms/Storage_room/spawnpoint.position)
	add_room_ghost_spawns(storage_room)
	
	Global.ghost.change_room(Global.ghost_spawnpoints)
	Global.ghost.show()
	

func add_room_ghost_spawns(room : Room) -> void:
	var spawnpoint := room.ghost_spawnpoint
	Global.ghost_spawnpoints.append(spawnpoint)
