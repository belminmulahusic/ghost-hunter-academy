class_name PlayerCharacter
extends CharacterBody2D

signal running_ended

const HP_MAX: int = 3

const SPEED: float = 60.0
const ACCELERATION: float = 20.0
const RUNNING_MULTIPLIER: float = 1.5
const ENDURANCE_MAX: int = 100
const ENDURANCE_PER_DECAY: int = 4
const ENDURANCE_DECAY_DELAY: float = 0.25
const ENDURANCE_REFILL_DELAY: float = 1.0
const ENDURANCE_REFILL_COOLDOWN: float = 3.0

var current_speed: float = SPEED
var direction: Vector2 = Vector2.ZERO
var is_moving: bool = false

var current_hp: int = HP_MAX

var ghost_is_in_range := false
var moving_allowed: bool = true
var is_running: bool = false
var wants_running: bool = false
var wants_hiding: bool = false
var refill_endurance: bool = false
var endurance_refill_cooldown: float = ENDURANCE_REFILL_COOLDOWN
var untill_endurance_refill: float = ENDURANCE_REFILL_DELAY
var untill_endurance_decay: float = ENDURANCE_DECAY_DELAY

var is_on_exorcism_cooldown: bool

@onready var inventory: PlayerInventory = $Inventory
@onready var backpack: PlayerInventory = $Backpack
@onready var exorcism_timer: Timer = $ExorcismTimer
@onready var academy_points: AcademyPoints = $AcademyPoints

@onready var body_sprite: Sprite2D = $Skeleton/Body
@onready var eyes_sprite: Sprite2D = $Skeleton/Eyes
@onready var outfit_sprite: Sprite2D = $Skeleton/Outfit
@onready var hairstyle_sprite: Sprite2D = $Skeleton/Hairstyle
@onready var accessories_sprite: Sprite2D = $Skeleton/Accessories

@onready var animation_tree: AnimationTree = $AnimationTree
@onready var animation_mode: AnimationNodeStateMachinePlayback = (
	animation_tree.get("parameters/playback"))
@onready var flashlight : PointLight2D = $PointLight2D
@onready var player_skeleton : CanvasGroup = $Skeleton
@onready var camera : Camera2D = $Camera2D
@onready var hp_ui: TextureProgressBar = Global.player_hp
@onready var exorcism_effects: AnimatedSprite2D = $effects
@onready var hit_sound: AudioStream = preload("res://player/assets/hit_sound.mp3")
@onready var heal_particle: CPUParticles2D = $HealParticle

#Regarding weird error messages on project startup
# https://github.com/godotengine/godot/issues/85456


func _ready() -> void:
	var skin_helper := SkinHelper.new(academy_points)
	var type: SkinHelper.SpriteType = SkinHelper.SpriteType.BODY
	while type != SkinHelper.SpriteType.NONE:
		match type:
			SkinHelper.SpriteType.BODY:
				body_sprite.texture =\
						load(skin_helper.SKIN_PATH + skin_helper.type_asset_path[type])
			SkinHelper.SpriteType.EYES:
				eyes_sprite.texture =\
						load(skin_helper.SKIN_PATH + skin_helper.type_asset_path[type])
			SkinHelper.SpriteType.OUTFIT:
				outfit_sprite.texture =\
						load(skin_helper.SKIN_PATH + skin_helper.type_asset_path[type])
			SkinHelper.SpriteType.HAIRSTYLE:
				hairstyle_sprite.texture =\
						load(skin_helper.SKIN_PATH + skin_helper.type_asset_path[type])
			SkinHelper.SpriteType.ACCESSORIES:
				if skin_helper.type_index[type] == 0:
					accessories_sprite.texture = null
				else:
					accessories_sprite.texture =\
							load(skin_helper.SKIN_PATH + skin_helper.type_asset_path[type])
		type = SkinHelper.next_sprite_type_value(type)
	skin_helper.queue_free()

	Global.endurance_status.min_value = 0
	Global.endurance_status.max_value = ENDURANCE_MAX
	Global.endurance_status.step = 1
	Global.endurance_status.value = ENDURANCE_MAX

	hp_ui.max_value = HP_MAX
	hp_ui.value = current_hp
	hp_ui.stretch_margin_right = hp_ui.texture_under.get_width() * HP_MAX


func _process(delta: float) -> void:
	if wants_running && Global.endurance_status.value > 0 && direction.length() > 0.0:
		is_running = true
		#line below could be used to fix endurance refill if player has no endurance but wants to run
		#endurance_refill_cooldown = ENDURANCE_REFILL_DELAY
	else:
		is_running = false
	if Global.endurance_status.value <= 0:
		running_ended.emit()

	if is_running:
		current_speed = SPEED * RUNNING_MULTIPLIER
		refill_endurance = false
		if untill_endurance_decay > 0.0:
			untill_endurance_decay -= delta
		elif untill_endurance_decay <= 0.0:
			Global.endurance_status.value -= ENDURANCE_PER_DECAY
			untill_endurance_decay = ENDURANCE_DECAY_DELAY
			#has to be removed for fix mentioned some lines above
			endurance_refill_cooldown = ENDURANCE_REFILL_COOLDOWN
	else:
		current_speed = SPEED
		if endurance_refill_cooldown > 0.0 && Global.endurance_status.value != ENDURANCE_MAX:
			endurance_refill_cooldown -= delta
		elif endurance_refill_cooldown <= 0.0:
			refill_endurance = true

	if refill_endurance:
		if untill_endurance_refill > 0.0:
			untill_endurance_refill -= delta
		elif untill_endurance_refill <= 0.0:
			Global.endurance_status.value += ENDURANCE_PER_DECAY
			untill_endurance_refill = ENDURANCE_REFILL_DELAY


func _unhandled_input(event: InputEvent) -> void:
	if not Global.player_controls_enabled:
		return
	if event.is_action_released("move_down") && event.is_action_released("move_down")\
			&& event.is_action_released("move_right") && event.is_action_released("move_left"):
		wants_running = false
	if event.is_action("move_run") && event is InputEventKey:
		if event.is_action_pressed("move_run"):
			wants_running = true
		elif event.is_action_released("move_run"):
			wants_running = false
	elif event.is_action("move_run") && event is InputEventJoypadMotion:
		if event.get_action_strength("move_run") > 0.1:
			wants_running = true
		else:
			wants_running = false
	elif event.is_action("move_run") && event is InputEventAction:
		if event.is_pressed():
			wants_running = true
		else:
			wants_running = false


func toggle_hiding(_hidden: bool) -> void:
	if _hidden:
		player_skeleton.hide()
		camera.zoom = Vector2(5, 5)
		flashlight.texture_scale = 0.2
	else:
		player_skeleton.show()
		camera.zoom = Vector2(4,4)
		flashlight.texture_scale = 0.5

func _physics_process(_delta: float) -> void:
	# Get the input direction and handle the movement/deceleration.
	if !moving_allowed or not Global.player_controls_enabled:
		direction = Vector2.ZERO
		wants_running = false
		running_ended.emit()
	else:
		direction = Input.get_vector("move_left", "move_right", "move_up", "move_down", 0.1)

	if direction.length() > 0 && moving_allowed && Global.player_controls_enabled:
		if !Global.sound.footstep_player.playing:
			Global.sound.footstep_player.play()
		if Global.player.is_running:
			Global.sound.footstep_player.pitch_scale = 1.5
		else:
			if Global.sound.is_greater_or_less(direction, 0.5):
				Global.sound.footstep_player.pitch_scale = 1
			else:
				Global.sound.footstep_player.pitch_scale = 0.5

		if !Global.sound.footstep_player.playing:
			Global.sound.footstep_player.play()
		if Global.player.is_running:
			Global.sound.footstep_player.pitch_scale = 1.5
		else:
			if Global.sound.is_greater_or_less(direction, 0.5):
				Global.sound.footstep_player.pitch_scale = 1
			else:
				Global.sound.footstep_player.pitch_scale = 0.5
		velocity = velocity.move_toward(direction * current_speed, ACCELERATION)
		animation_tree["parameters/Run/BlendSpaceRun/blend_position"] = direction
		animation_tree["parameters/Idle/blend_position"] = direction
		animation_tree["parameters/Hurt/blend_position"] = direction
		animation_tree["parameters/Run/TimeScale/scale"] = 0.5 +\
				((direction.length() * current_speed) / SPEED) * 0.7
		is_moving = true
		animation_mode.travel("Run")
	else:
		Global.sound.footstep_player.stop()
		animation_mode.travel("Idle")
		is_moving = false
		velocity = velocity.move_toward(Vector2.ZERO, ACCELERATION)

	if !Global.is_hiding:
		if Global.is_flashlight_on:
			flashlight.texture_scale = 0.5
		else:
			flashlight.texture_scale = 0.2

	#returns true when colliding
	move_and_slide()


func is_ghost_in_range() -> bool:
	return ghost_is_in_range
func _on_exorcism_range_body_entered(body: Node2D) -> void:
	if body.is_in_group("Ghost"):
		ghost_is_in_range = true


func _on_exorcism_range_body_exited(body: Node2D) -> void:
	if body.is_in_group("Ghost"):
		ghost_is_in_range = false


func damage(amount: int) -> bool:
	Global.sound.play_fx(hit_sound, Global.sound.hit_volume)
	Global.sound.play_damage_sound()
	current_hp -= amount
	if current_hp < 0:
		current_hp = 0
	Global.player_hp.value = current_hp
	moving_allowed = false
	animation_mode.travel("Hurt")
	return true

func heal(amount: int) -> bool:
	if current_hp == HP_MAX:
		return false
	current_hp += amount
	if current_hp > HP_MAX:
		current_hp = HP_MAX
	Global.player_hp.value = current_hp
	return true

func _on_animation_tree_animation_finished(anim_name: StringName) -> void:
	if anim_name.begins_with("hurt"):
		moving_allowed = true
		if is_moving:
			animation_mode.travel("Run")
		else:
			animation_mode.travel("Idle")
		if current_hp == 0:
			Global.level_ended.emit(false)
			Global.main_scene.load_end_screen(false)

func start_exorcism_cooldown(initial: int) -> void:
	exorcism_timer.wait_time = initial
	is_on_exorcism_cooldown = true
	exorcism_timer.start()


func _on_exorcism_timer_timeout() -> void:
	is_on_exorcism_cooldown = false
