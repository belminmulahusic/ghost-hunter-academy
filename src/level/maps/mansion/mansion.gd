class_name Mansion
extends Node2D

#Rooms
var living_room: Room
var kitchen: Room
var hallway: Room
var garage: Room
var master_bedroom: Room
var bathroom: Room
var kids_room: Room
var storage_room: Room
var bookshelf_animation_played := false
var hiding_carpets :Array[TextureProgressBar]= []

@onready var spawn: Marker2D = $Player_spawn
@onready var ghost_barriers: StaticBody2D = $Rooms/Ghost_barriers
@onready var canvas: CanvasModulate = $CanvasModulate

@onready var livingroom_item_spots: Node2D = $ItemSpots/Livingroom
@onready var kitchen_item_spots: Node2D = $ItemSpots/Kitchen
@onready var hallway_item_spots: Node2D = $ItemSpots/Hallway
@onready var garage_item_spots: Node2D = $ItemSpots/Garage
@onready var bath_item_spots: Node2D = $ItemSpots/Bath
@onready var kidsroom_item_spots: Node2D = $ItemSpots/Kidsroom
@onready var storage_item_spots: Node2D = $ItemSpots/Storage
@onready var bedroom_item_spots: Node2D = $ItemSpots/Bedroom
@onready var kitchen_sink: Sprite2D  = $interactions/kitchen_sink/kitchen_sink_sprite
@onready var kitchen_sink_animation: AnimationPlayer = $interactions/kitchen_sink/ \
														kitchen_sink_sprite/AnimationPlayer
@onready var toilet_collision: CollisionShape2D = $interactions/toilet/toilet_area/CollisionShape2D
@onready var bathroom_sink: Sprite2D = $interactions/bathroom_sink/bathroom_sink_sprite
@onready var bathroom_sink_animation: AnimationPlayer = $interactions/bathroom_sink/ \
															bathroom_sink_sprite/AnimationPlayer
@onready var storage_bookshelf: Sprite2D = $interactions/storage_bookshelf/ \
											storage_bookshelf_sprite
@onready var storage_bookshelf_animation: AnimationPlayer = $interactions/storage_bookshelf/ \
											storage_bookshelf_sprite/AnimationPlayer
@onready var storage_bookshelf_position: Vector2 = Vector2(150, -170)
@onready var jack_in_the_box_animation: AnimationPlayer = $interactions/kids_room_toy \
															/jack_in_the_box/AnimationPlayer
@onready var water_running_sound: AudioStream = preload("res://level/maps/mansion/assets/faucet_running.mp3")
@onready var toilet_flush_sound: AudioStream = preload("res://level/maps/mansion/assets/toilet_flush.mp3")
@onready var falling_books_sound: AudioStream = preload("res://level/maps/mansion/assets/toilet_flush.mp3")
@onready var jack_in_the_box_sound: AudioStream = \
				preload("res://level/maps/mansion/assets/jack_in_the_box_sound.mp3")
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	Global.current_level = self
	Global.player.position = spawn.position
	Global.player.show()

	living_room = Room.new(
		20.5,
		($Rooms/Livingroom/spawnpoint as Node2D).position,
		$Rooms/Livingroom as Area2D,
		livingroom_item_spots.get_children()
	)
	add_room_ghost_spawns(living_room)

	kitchen = Room.new(
		18.2,
		($Rooms/Kitchen/spawnpoint as Node2D).position,
		$Rooms/Kitchen as Area2D,
		kitchen_item_spots.get_children()
	)
	add_room_ghost_spawns(kitchen)

	hallway = Room.new(
		17.9,
		($Rooms/Hallway/spawnpoint as Node2D).position,
		$Rooms/Hallway as Area2D,
		hallway_item_spots.get_children()
	)
	add_room_ghost_spawns(hallway)

	garage = Room.new(
		15,
		($Rooms/Garage/spawnpoint as Node2D).position,
		$Rooms/Garage as Area2D,
		garage_item_spots.get_children()
	)
	add_room_ghost_spawns(garage)

	master_bedroom = Room.new(
		21.8,
		($Rooms/Masterbedroom/spawnpoint as Node2D).position,
		$Rooms/Masterbedroom as Area2D,
		bedroom_item_spots.get_children()
	)
	add_room_ghost_spawns(master_bedroom)

	bathroom = Room.new(
		19,
		($Rooms/Bathroom/spawnpoint as Node2D).position,
		$Rooms/Bathroom as Area2D,
		bath_item_spots.get_children()
	)
	add_room_ghost_spawns(bathroom)

	kids_room = Room.new(
		22,
		($Rooms/Kids_room/spawnpoint as Node2D).position,
		$Rooms/Kids_room as Area2D,
		kidsroom_item_spots.get_children()
	)
	add_room_ghost_spawns(kids_room)

	storage_room = Room.new(
		20.1,
		($Rooms/Storage_room/spawnpoint as Node2D).position,
		$Rooms/Storage_room as Area2D,
		storage_item_spots.get_children()
	)
	add_room_ghost_spawns(storage_room)

	Global.ghost.change_room(Global.ghost_spawnpoints)
	Global.is_hiding_possible = true

	hiding_carpets.append($Hidingspots/hiding_carpets/livingroom_carpet)
	hiding_carpets.append($Hidingspots/hiding_carpets/masterbedroom_carpet)
	hiding_carpets.append($Hidingspots/hiding_carpets/storage_carpet)

	for carpet:TextureProgressBar in hiding_carpets:
		carpet.value = 100


func add_room_ghost_spawns(room: Room) -> void:
	var spawnpoint := room.ghost_spawnpoint
	Global.ghost_spawnpoints.append(spawnpoint)


func update_temperature_on_entry(room: Room) -> void:
	print("Ghost room: " + room.area.name)
	room.current_temperature = randf_range(
		Global.ghost.ghost_object.temperature.x, Global.ghost.ghost_object.temperature.y
	)
	Global.ghost_room = room


func update_temperature_on_exit(room: Room) -> void:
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


func _on_backpack_body_entered(body: Node2D) -> void:
	if body.is_in_group("Player"):
		Global.is_at_backpack = true


func _on_backpack_body_exited(body: Node2D) -> void:
	if body.is_in_group("Player"):
		Global.is_at_backpack = false


func create_animation_timer(timer_name: String, duration: int = 15) -> void:
	var animation_timer := Timer.new()
	animation_timer.name = timer_name
	animation_timer.wait_time = duration
	animation_timer.one_shot = true
	animation_timer.timeout.connect(_on_animation_timer_timeout.bind(timer_name))
	add_child(animation_timer)
	animation_timer.start()


func _on_animation_timer_timeout(timer_name: String) -> void:
	if timer_name == "kitchen_sink":
		kitchen_sink.visible = false
		kitchen_sink_animation.stop()
	elif timer_name == "bathroom_sink":
		bathroom_sink.visible = false
		bathroom_sink_animation.stop()

func _on_kitchen_sink_area_body_entered(body: Node2D) -> void:
	if body.is_in_group("Ghost") and Global.ghost.interaction() \
	and not kitchen_sink_animation.is_playing():
		kitchen_sink.visible = true
		kitchen_sink_animation.play("water_running")
		Global.sound.play_fx_2d(water_running_sound, kitchen_sink.position, Global.sound.water_running_volume)
		create_animation_timer("kitchen_sink", 14)
		Global.ghost_interaction.new_emf_event(kitchen_sink.position, 15)


func _on_toilet_area_body_entered(body: Node2D) -> void:
	if body.is_in_group("Ghost") and Global.ghost.interaction():
		Global.sound.play_fx_2d(toilet_flush_sound, toilet_collision.position, Global.sound.toilet_flush_volume)
		Global.ghost_interaction.new_emf_event(toilet_collision.position, 9)


func _on_bathrrom_sink_area_body_entered(body: Node2D) -> void:
	if body.is_in_group("Ghost") and Global.ghost.interaction() \
		and not bathroom_sink_animation.is_playing():
		bathroom_sink.visible = true
		bathroom_sink_animation.play("faucet_dripping")
		Global.sound.play_fx_2d(water_running_sound, bathroom_sink.position, Global.sound.water_running_volume)
		create_animation_timer("bathroom_sink", 14)
		Global.ghost_interaction.new_emf_event(bathroom_sink.position, 15)


func _on_storage_bookshelf_area_body_entered(body: Node2D) -> void:
	if body.is_in_group("Ghost") and Global.ghost.interaction() \
		and not bookshelf_animation_played:
		storage_bookshelf.visible = true
		storage_bookshelf_animation.play("falling_books")
		Global.sound.play_fx_2d(falling_books_sound, storage_bookshelf.position, Global.sound.falling_books_volume)
		bookshelf_animation_played = true
		Global.ghost_interaction.new_emf_event(storage_bookshelf_position, 15)


func _on_toy_area_body_entered(body: Node2D) -> void:
	if body.is_in_group("Ghost") and Global.ghost.interaction() \
		and not jack_in_the_box_animation.is_playing():
		jack_in_the_box_animation.play("playing")
		Global.sound.play_jack_in_the_box_sound(body.position)
		Global.sound.play_fx_2d(jack_in_the_box_sound, body.position, Global.sound.jack_in_the_box_volume)
		Global.ghost_interaction.new_emf_event(body.position, 15)

func set_hiding_carpets(loading_percentage: float) -> void:
	for carpet: TextureProgressBar in hiding_carpets:
		carpet.value = 100 * loading_percentage

func unload_hiding_carpets(remaining_time: float) -> void:
	for carpet in hiding_carpets:
		change_max_value(carpet, Global.hud.hiding_time)
		carpet.value = remaining_time

func load_hiding_carpets(remaining_time: float) -> bool:
	for carpet in hiding_carpets:
		#change_max_value(carpet, Global.hud.hide_cooldown_time)
		carpet.value = carpet.max_value - remaining_time
	return hiding_carpets[0].value == hiding_carpets[0].max_value

func change_max_value(carpet: TextureProgressBar, new_max_value: float) -> void:
	var loaded_percentage: float
	if carpet.max_value != new_max_value:
		print("unequals")
		#print(carpet.max_value)
		#print(new_max_value)
		loaded_percentage = carpet.value / carpet.max_value
		print("loaded percentage", loaded_percentage)
		carpet.max_value = new_max_value
		carpet.value = carpet.max_value * loaded_percentage
		print("carpet value", carpet.value)
