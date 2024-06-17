class_name ButtonContainer
extends Control

@onready var use_button: BetterButton = $UseButton
@onready var backpack_button: BetterButton = $BackpackButton
@onready var run_button: BetterButton = $RunButton
@onready var hide_button: BetterButton = $HideButton
@onready var hiding_timer: Timer = $HideButton/HidingTimer
@onready var hiding_cooldown: Timer = $HideButton/HidingCooldown
