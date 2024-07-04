class_name GhostMain
extends CharacterBody2D

enum State {
	ROAMING,
	HUNTING
}

const DAMAGE_RANGE: float = 25.0
const DAMAGE_COOLDOWN: float = 1.0
const SAME_ROOM_TRESHOLT: int = 60

@export var ghosts: Array[GhostData]
@export var idle_time: int = 2
@export var walking_time: int = 4
@export var hitpoints: int = 2

@export_group("Aggro")
@export var aggro_default_mult: float = 1.0
@export var aggro_same_room_mult: float = 3.0
@export var aggro_item_mult: float = 0.1
@export var aggro_item_threshold: int = 25
@export var aggro_reset_min: int = 0
@export var aggro_reset_max: int = 20

@export_group("Hunt")
@export var hunt_start_threshold: int = 70
@export var hunt_time_min: int = 50
@export var hunt_time_max: int = 80

@export_group("EMF")
@export var random_emf_drop_chance_max: int = 100


var state: State
var roaming_state_script: Roaming = null
var hunting_state_script: Hunting = null
var current_state_script: GhostState = null
var player: Node2D = null
var ghost_object: GhostData
var direction := Vector2.ZERO
var ghost_current_room: Vector2
var old_position: Vector2
var ghost_aggro : float = 1
var line_of_sight : bool = false
var you_escaped := preload("res://ui/hunt_effect/you_escaped.tscn")
var getting_hunted_text := preload("res://ui/hunt_effect/getting_hunted_text.tscn")
var ghost_hurt_texture := preload("res://ghosts/Assets/ghost_sprite_damaged.png")
var time_with_player_room: float = 0.0

@onready var animation_tree := $AnimationTree
@onready var state_machine: AnimationNodeStateMachinePlayback = (
	animation_tree.get("parameters/playback"))
@onready var timer : Timer = $State_Timer
@onready var room_change_timer : Timer = $Room_change_timer
@onready var aggro_timer : Timer = $Aggro_Timer
@onready var hunt_timer : Timer = $Hunt_Timer
@onready var pathfinder : NavigationAgent2D = $AIPathFinder
@onready var los := $"Line-of-sight"
@onready var hit_timer : Timer = $Hit_Timer
@onready var last_position_timer : Timer = $Last_position_Timer
@onready var damage_cast: RayCast2D = $DamageCast
@onready var ghost_sprite: Sprite2D = $GhostSprite
@onready var damaged_timer: Timer = $DamagedTimer
@onready var hunt_music: AudioStream = preload("res://ghosts/Assets/hunt_music.mp3")
@onready var heartbeat_player: AudioStreamPlayer = $HeartbeatPlayer


func _ready() -> void:
	ghost_object = get_random_ghost()
	Global.ghost = self
	player = Global.player
	self.visible = false

	hunting_state_script = Hunting.new()
	roaming_state_script = Roaming.new()

	roaming_state_script.set_ghost(self)
	hunting_state_script.set_ghost(self)
	hunting_state_script.hit_cooldown = DAMAGE_COOLDOWN

	switch_state(State.ROAMING)
	aggro_timer.start(10)

func _process(delta: float) -> void:
	if state == State.ROAMING && Global.ghost_room == Global.player_room\
			&& (SAME_ROOM_TRESHOLT) > (time_with_player_room + delta):
		time_with_player_room += delta
	if state == State.HUNTING && damage_cast.is_colliding()\
			&& damage_cast.get_collider() is PlayerCharacter\
			&& hit_timer.is_stopped() && !Global.is_hiding:
		var collision_player: PlayerCharacter = damage_cast.get_collider()
		if collision_player.damage(1):
			hunting_state_script.let_off_player()
			stop_hunt()

func _physics_process(_delta: float) -> void:
	if current_state_script && damaged_timer.is_stopped():
		current_state_script.update()
	else:
		state_machine.travel("Idle")

func get_random_ghost() -> GhostData:
	if ghosts.is_empty():
		return null
	var ghost: GhostData = ghosts[randi() % ghosts.size()]
	if OS.is_debug_build():
		print("Choosing Ghost: %s" % ghost.name)
	return ghost

func switch_state(new_state: State) -> void:
	state = new_state
	if current_state_script:
		current_state_script.exit()
	match state:
		State.ROAMING:
			current_state_script = roaming_state_script
		State.HUNTING:
			current_state_script = hunting_state_script
	if current_state_script:
		current_state_script.enter()

func update_animation(_direction: Vector2) -> void:
	if _direction != Vector2.ZERO:
		animation_tree.set("parameters/Walk/blend_position", _direction)
		animation_tree.set("parameters/Idle/blend_position", _direction)
		animation_tree.set("parameters/Run/blend_position", _direction)

func change_room(room_list: Array[Vector2]) -> void:
	if state == State.ROAMING:
		roaming_state_script.change_room(room_list)

func change_aggro(multiplier: float) -> void:
	if ghost_aggro >= 50 && ghost_aggro > randi_range(0, 100):
		start_hunt()

	var new_aggro: float = ghost_aggro + ghost_object.aggro_multiplier * multiplier
	if new_aggro < 100:
		ghost_aggro = new_aggro

func _on_aggro_timer_timeout() -> void:
	var multiplier: float = aggro_default_mult
	var same_room_time := randi_range(roundi(time_with_player_room), SAME_ROOM_TRESHOLT)
	if same_room_time > (SAME_ROOM_TRESHOLT - 1) && Global.ghost_room == Global.player_room:
		time_with_player_room = 0.0
		multiplier = aggro_same_room_mult
	if ghost_aggro >= hunt_start_threshold && ghost_aggro > randi_range(0, 100):
		start_hunt()
	change_aggro(multiplier)

func _on_state_timer_timeout() -> void:
	roaming_state_script.on_timer_timeout()

func _on_room_change_timer_timeout() -> void:
	roaming_state_script.on_room_change_timer_timeout()

func _on_hunt_timer_timeout() -> void:
	Global.hud.add_child(you_escaped.instantiate())
	stop_hunt()

func _on_hit_timer_timeout() -> void:
	hunting_state_script.on_hit_timer_timeout()

func _on_last_position_timer_timeout() -> void:
	hunting_state_script.on_last_position_timer_timeout()

func damage() -> bool:
	hitpoints -= 1
	ghost_sprite.texture = ghost_hurt_texture
	return hitpoints <= 0

func start_damage_anim() -> void:
	(ghost_sprite.material as ShaderMaterial).set_shader_parameter("mix_color", 0.65)
	hit_timer.start(1)
	damaged_timer.start(0.5)
	await damaged_timer.timeout
	(ghost_sprite.material as ShaderMaterial).set_shader_parameter("mix_color", 0.0)

func interaction() -> bool:
	if ghost_aggro >= randi_range(1, 100) && 2 > randi_range(0, 9):
		return true
	return false

func start_hunt() -> void:
	if hitpoints > 0:
		Global.hud.add_child(getting_hunted_text.instantiate())
		Global.sound.play_background_music(hunt_music)
		aggro_timer.stop()
		hunt_timer.start(randi_range(hunt_time_min, hunt_time_max))
		switch_state(State.HUNTING)
		damage_cast.enabled = true
		hit_timer.start(DAMAGE_COOLDOWN)

func stop_hunt() -> void:
	Global.sound.play_background_music()
	damage_cast.enabled = false
	aggro_timer.start(10)
	switch_state(State.ROAMING)
	ghost_aggro = randi_range(aggro_reset_min, aggro_reset_max)
	hunt_timer.stop()


func _on_drop_emf_timer_timeout() -> void:
	if state == State.ROAMING && ghost_aggro >= randi_range(0, random_emf_drop_chance_max):
		roaming_state_script.drop_emf_event()
