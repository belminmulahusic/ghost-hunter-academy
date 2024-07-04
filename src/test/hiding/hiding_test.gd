# GdUnit generated TestSuite
class_name GameHudTest
extends GdUnitTestSuite
@warning_ignore('unused_parameter')
@warning_ignore('return_value_discarded')
# gdlint: disable = constant-name
# gdlint: disable = function-name
# gdlint: disable = private-method-call

# TestSuite generated from
const __source = 'res://ui/hud.gd'

func test__entering_hiding_hud_disabled() -> void:
	Global.is_hiding = true
	Global.items_enabled = false
	Global.current_level = auto_free(Mansion.new())
	var hud: GameHud = auto_free(GameHud.new())
	hud.active_item_hud = auto_free(Control.new())
	hud.active_virtual_joystick = auto_free(VirtualJoystick.new())
	hud.active_button_container = auto_free(ButtonContainer.new())
	hud.active_button_container.use_button = auto_free(BetterButton.new())
	hud.active_button_container.run_button = auto_free(BetterButton.new())
	hud.active_button_container.hiding_timer = auto_free(Timer.new())
	hud.hotbar = auto_free(Control.new())
	hud.item_name_display = auto_free(Label.new())
	hud.endurance_status = auto_free(TextureProgressBar.new())
	hud.help_button = auto_free(Control.new())
	hud.phone_button = auto_free(TouchScreenButton.new())

	hud._entering_hiding()

	assert_bool(hud.active_item_hud.visible).is_false()
	assert_bool(hud.active_button_container.use_button.visible).is_false()
	assert_bool(hud.active_button_container.run_button.visible).is_false()
	assert_bool(hud.hotbar.visible).is_false()
	assert_bool(hud.item_name_display.visible).is_false()
	assert_bool(hud.endurance_status.visible).is_false()

func test__leaving_hiding_hud_enabled() -> void:
	Global.is_hiding = false
	Global.items_enabled = true
	var hud: GameHud = auto_free(GameHud.new())
	hud.active_item_hud = auto_free(Control.new())
	hud.active_virtual_joystick = auto_free(VirtualJoystick.new())
	hud.active_button_container = auto_free(ButtonContainer.new())
	hud.active_button_container.use_button = auto_free(BetterButton.new())
	hud.active_button_container.run_button = auto_free(BetterButton.new())
	hud.active_button_container.hiding_timer = auto_free(Timer.new())
	hud.hotbar = auto_free(Control.new())
	hud.item_name_display = auto_free(Label.new())
	hud.endurance_status = auto_free(TextureProgressBar.new())
	hud.help_button = auto_free(Control.new())
	hud.phone_button = auto_free(TouchScreenButton.new())

	hud._entering_hiding()
	hud._leaving_hiding()

	assert_bool(hud.active_item_hud.visible).is_true()
	assert_bool(hud.active_button_container.use_button.visible).is_true()
	assert_bool(hud.active_button_container.run_button.visible).is_true()
	assert_bool(hud.hotbar.visible).is_true()
	assert_bool(hud.item_name_display.visible).is_true()
	assert_bool(hud.endurance_status.visible).is_true()
	assert_bool(hud.carpets_loaded).is_false()

func test_transisition_player_fade_to_black() -> void:
	var hud: GameHud = auto_free(GameHud.new())
	hud.transition_rect = auto_free(ColorRect.new())
	hud.transition_player = auto_free(AnimationPlayer.new())

	hud.fade_to_black()
	assert_bool(hud.transition_rect.visible).is_true()
	#assert_signal(hud).is_emitted("fading_animation_finished")

func test_transition_player_fade_from_black() -> void:
	var hud: GameHud = auto_free(GameHud.new())
	hud.transition_rect = auto_free(ColorRect.new())
	hud.transition_player = auto_free(AnimationPlayer.new())

	hud.fade_from_black()
	assert_bool(hud.transition_rect.visible).is_true()
	#assert_signal(hud).is_emitted("fading_animation_finished")

func test_toggle_hiding_true() -> void:
	var player: PlayerCharacter = auto_free(PlayerCharacter.new())
	player.player_skeleton = auto_free(CanvasGroup.new())
	player.camera = auto_free(Camera2D.new())
	player.flashlight = auto_free(PointLight2D.new())

	player.toggle_hiding(true)

	assert_bool(player.player_skeleton.visible).is_false()
	assert_vector(player.camera.zoom).is_equal(Vector2(5,5))
	assert_float(snappedf(player.flashlight.texture_scale, 0.001)).is_equal(0.2)

func test_set_hiding_carpets() -> void:
	var mansion: Mansion = auto_free(Mansion.new())
	var carpet_1: TextureProgressBar = auto_free(TextureProgressBar.new())
	var carpet_2: TextureProgressBar = auto_free(TextureProgressBar.new())
	mansion.hiding_carpets = [carpet_1, carpet_2]

	mansion.set_hiding_carpets(80)

	assert_float(mansion.hiding_carpets[0].value).is_equal(80.0)
	assert_float(mansion.hiding_carpets[1].value).is_equal(80.0)
