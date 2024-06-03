class_name GhostMain
extends CharacterBody2D

enum State {
	ROAMING,
	HUNTING
}

const DAMAGE_RANGE: float = 25.0
const DAMAGE_COOLDOWN: float = 3.0

@export var idle_time: int = 2
@export var walking_time: int = 4
@export var room_change_time: int

var state: State
var roaming_state_script: Roaming = null
var hunting_state_script: Hunting = null
var current_state_script: GhostState = null
var player: Node2D = null
var ghost_object: Ghost
var hitpoints := 2
var direction := Vector2.ZERO
var ghost_current_room: Vector2
var old_position: Vector2
var ghost_aggro : float = 1
var new_aggro: float
var line_of_sight : bool = false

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


func _ready() -> void:
	var instance: GhostCreator = GhostCreator.new()
	ghost_object = instance.get_random_ghost()
	player = Global.player
	self.visible = true

	hunting_state_script = Hunting.new()
	roaming_state_script = Roaming.new()

	roaming_state_script.set_ghost(self)
	hunting_state_script.set_ghost(self)

	switch_state(State.ROAMING)
	aggro_timer.start(10)

func _process(delta: float) -> void:
	if state == State.HUNTING && $DamageCast.is_colliding()\
			&& $DamageCast.get_collider() is PlayerCharacter\
			&& $DamageCooldown.is_stopped():
		var player: PlayerCharacter = $DamageCast.get_collider()
		$DamageCooldown.start(DAMAGE_COOLDOWN)
		if await player.damage(1):
			stop_hunt()

func _physics_process(_delta: float) -> void:
	

	if current_state_script:
		current_state_script.update()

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

func _on_aggro_timer_timeout() -> void:
	if ghost_aggro >= 50 && ghost_aggro > randi_range(0, 100):
		start_hunt()
	new_aggro = ghost_aggro + ghost_object.base_aggro * ghost_object.aggro_multiplier
	if new_aggro < 100:
		ghost_aggro = new_aggro

func _on_state_timer_timeout() -> void:
	roaming_state_script.on_timer_timeout()

func _on_room_change_timer_timeout() -> void:
	roaming_state_script.on_room_change_timer_timeout()

func _on_hunt_timer_timeout() -> void:
	stop_hunt()

func _on_hit_timer_timeout() -> void:
	hunting_state_script.on_hit_timer_timeout()

func _on_last_position_timer_timeout() -> void:
	hunting_state_script.on_last_position_timer_timeout()

func _on_damage_body_entered(body: Node2D) -> void:
	if body is CharacterBody2D and not hunting_state_script.has_hit and !Global.is_hiding:
		hunting_state_script.let_off_player()

func damage() -> bool:
	hitpoints -= 1
	return hitpoints <= 0

func interaction(is_book: bool) -> bool:
	if(ghost_aggro >= randi_range(1,100) && 2 > randi_range(0,9) && state == State.ROAMING):
		if is_book && ghost_object.is_writing:
			return true
	return false

func start_hunt() -> void:
	aggro_timer.stop()
	hunt_timer.start(randi_range(60, 120))
	switch_state(State.HUNTING)
	$DamageCast.enabled = true
	$DamageCooldown.start(DAMAGE_COOLDOWN)

func stop_hunt() -> void:
	$DamageCast.enabled = false
	aggro_timer.start(10)
	switch_state(State.ROAMING)
	ghost_aggro = randi_range(10, 30)
	hunt_timer.stop()
