extends Node

signal inventory_updated  # emit when inventory is changed
signal storage_updated  # emit when inventory is changed
signal academy_points_updated
signal academy_points_added(value: int)
signal level_ended(is_win: bool)
signal player_could_pickup(can_pickup: bool, placed_item: PlaceItem)
signal show_help_text(message: OverlayMessage)
signal pause_help_pipeline(paused: bool)
signal hide_ui(hide: bool)
signal item_bought(id: int)
signal load_game
signal save_game
signal input_device_changed(new_input: InputMode)

enum InputMode {KEYBOARD, CONTROLLER, TOUCH}

var main_scene: MainScene
var item_slot := preload("res://ui/hotbar/item_slot.tscn")
var hud: GameHud
var item_hud: Control
var item_container: Node
var input_panel: InputPanel
var sound: GameSounds
var round_time: float
var shop: ShopManager

var endurance_status: TextureProgressBar
var player_hp: TextureProgressBar
var player: PlayerCharacter
var player_room: Room
var items: Array[ItemData]

var is_joy_connected: bool = false
var is_walking: bool
var is_flashlight_on: bool
var in_hiding_area : bool
var is_hiding_possible : bool
var is_hiding : bool
var is_at_backpack: bool
var is_phone_open: bool = false
var is_playerhelp_open: bool
var active_input: InputMode

var items_enabled : bool
var player_controls_enabled: bool
var disable_ui: bool

var current_scene: Node
var current_level: Mansion

var ghost: GhostMain
var ghost_spawnpoints: Array[Vector2]
var ghost_room: Room
var ghost_interaction : GhostInteraction
