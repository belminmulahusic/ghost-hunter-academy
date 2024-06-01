extends Node2D
class_name Level

@onready var spawn: Marker2D = $Player_spawn
@onready var canvas: CanvasModulate = $CanvasModulate
# @onready var player : CharacterBody2D = Global.player as CharacterBody2D

#Rooms
var living_room : Room
var kitchen : Room
var hallway : Room
var garage : Room
var master_bedroom : Room
var bathroom : Room
var kids_room : Room
var storage_room : Room

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	Global.player.position = spawn.position
	Global.player.show()


	living_room = Room.new(20.5, $Rooms/Livingroom/spawnpoint.position, $Rooms/Livingroom)
	add_room_ghost_spawns(living_room)

	kitchen = Room.new(18.2, $Rooms/Kitchen/spawnpoint.position, $Rooms/Kitchen)
	add_room_ghost_spawns(kitchen)

	hallway = Room.new(17.9, $Rooms/Hallway/spawnpoint.position, $Rooms/Hallway)
	add_room_ghost_spawns(hallway)

	garage = Room.new(15, $Rooms/Garage/spawnpoint.position, $Rooms/Garage)
	add_room_ghost_spawns(garage)

	master_bedroom = Room.new(21.8, $Rooms/Masterbedroom/spawnpoint.position, $Rooms/Masterbedroom)
	add_room_ghost_spawns(master_bedroom)

	bathroom = Room.new(19, $Rooms/Bathroom/spawnpoint.position, $Rooms/Bathroom)
	add_room_ghost_spawns(bathroom)

	kids_room = Room.new(22, $Rooms/Kids_room/spawnpoint.position, $Rooms/Kids_room)
	add_room_ghost_spawns(hallway)

	storage_room = Room.new(20.1, $Rooms/Storage_room/spawnpoint.position, $Rooms/Storage_room)
	add_room_ghost_spawns(storage_room)

	Global.ghost.change_room(Global.ghost_spawnpoints)
	Global.ghost.show()
	
	Global.is_hiding_possible = true


func add_room_ghost_spawns(room : Room) -> void:
	var spawnpoint := room.ghost_spawnpoint
	Global.ghost_spawnpoints.append(spawnpoint)

func update_temperature_on_entry(room : Room) -> void:
	room.current_temperature = randf_range(Global.ghost.ghost_object.temperature.x, Global.ghost.ghost_object.temperature.y)
	Global.ghost_room = room


func update_temperature_on_exit(room : Room) -> void:
	room.current_temperature = room.base_temperature

func _on_livingroom_body_entered(body: Area2D) -> void:
	if body.is_in_group("PlayerRoomShape"):
		Global.player_room = living_room
	if body.is_in_group("GhostRoomShape"):
		update_temperature_on_entry(living_room)


func _on_livingroom_body_exited(body: Area2D) -> void:
	if body.is_in_group("GhostRoomShape"):
		update_temperature_on_exit(living_room)


func _on_kitchen_body_entered(body: Area2D) -> void:
	if body.is_in_group("PlayerRoomShape"):
		Global.player_room = kitchen
	if body.is_in_group("GhostRoomShape"):
		update_temperature_on_entry(kitchen)


func _on_kitchen_body_exited(body: Area2D) -> void:
	if body.is_in_group("GhostRoomShape"):
		update_temperature_on_exit(kitchen)


func _on_hallway_body_entered(body: Area2D) -> void:
	if body.is_in_group("PlayerRoomShape"):
		Global.player_room = hallway
	if body.is_in_group("GhostRoomShape"):
		update_temperature_on_entry(hallway)


func _on_hallway_body_exited(body: Area2D) -> void:
	if body.is_in_group("GhostRoomShape"):
		update_temperature_on_exit(hallway)


func _on_garage_body_entered(body: Area2D) -> void:
	if body.is_in_group("PlayerRoomShape"):
		Global.player_room = garage
	if body.is_in_group("GhostRoomShape"):
		update_temperature_on_entry(garage)


func _on_garage_body_exited(body: Area2D) -> void:
	if body.is_in_group("GhostRoomShape"):
		update_temperature_on_exit(garage)


func _on_masterbedroom_body_entered(body: Area2D) -> void:
	if body.is_in_group("PlayerRoomShape"):
		Global.player_room = master_bedroom
	if body.is_in_group("GhostRoomShape"):
		update_temperature_on_entry(master_bedroom)


func _on_masterbedroom_body_exited(body: Area2D) -> void:
	if body.is_in_group("GhostRoomShape"):
		update_temperature_on_exit(master_bedroom)


func _on_bathroom_body_entered(body: Area2D) -> void:
	if body.is_in_group("PlayerRoomShape"):
		Global.player_room = bathroom
	if body.is_in_group("GhostRoomShape"):
		update_temperature_on_entry(bathroom)


func _on_bathroom_body_exited(body: Area2D) -> void:
	if body.is_in_group("GhostRoomShape"):
		update_temperature_on_exit(bathroom)


func _on_kids_room_body_entered(body: Area2D) -> void:
	if body.is_in_group("PlayerRoomShape"):
		Global.player_room = kids_room
	if body.is_in_group("GhostRoomShape"):
		update_temperature_on_entry(kids_room)


func _on_kids_room_body_exited(body: Area2D) -> void:
	if body.is_in_group("GhostRoomShape"):
		update_temperature_on_exit(kids_room)


func _on_storage_room_body_entered(body: Area2D) -> void:
	if body.is_in_group("PlayerRoomShape"):
		Global.player_room = storage_room
	if body.is_in_group("GhostRoomShape"):
		update_temperature_on_entry(storage_room)


func _on_storage_room_body_exited(body: Area2D) -> void:
	if body.is_in_group("GhostRoomShape"):
		update_temperature_on_exit(storage_room)


func _on_hidingspots_area_entered(body: Area2D) -> void:
	if body.is_in_group("PlayerRoomShape"):
			Global.in_hiding_area = true

func _on_hidingspots_area_exited(body: Area2D) -> void:
	if body.is_in_group("PlayerRoomShape"):
			Global.in_hiding_area = false
			

