extends Node

signal player_could_pickup(can_pickup: bool, placed_item: PlaceItem)

var main_scene: MainScene
var item_slot := preload("res://ui/hotbar/item_slot.tscn")
var hud: CanvasLayer
var item_hud: Control
var item_container: Node
var player: PlayerCharacter
var player_room: Room
var virtual_joystick: VirtualJoystick
var is_flashlight_on: bool
var endurance_status: TextureProgressBar
var sound: GameSounds
var is_walking: bool
var book_position: Vector2

var current_scene: Node
var current_level: Node2D

var ghost: GhostMain
var ghost_spawnpoints: Array
var ghost_room: Room
