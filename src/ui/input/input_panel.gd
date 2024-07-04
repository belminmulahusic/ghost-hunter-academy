class_name InputPanel
extends PanelContainer


var hide_childs: bool = false

@onready var hint_container: GridContainer = $MarginContainer/HintContainer
@onready var move_blendout: Timer = $MoveBlendout

static var label_font: Font = preload("res://items/thermometer/assets/superstar_memesbruh03.ttf")


func _ready() -> void:
	add_input_hint("move_up", "Up")
	add_input_hint("move_down", "Down")
	add_input_hint("move_left", "Left")
	add_input_hint("move_right", "Right")
	add_input_hint("open_help", "Open Help")
	move_blendout.start(10)


func _process(_delta: float) -> void:
	if (hint_container.get_children().is_empty() || hide_childs)\
			|| Global.active_input == Global.InputMode.TOUCH || !Settings.show_keybindings:
		hide()
	else:
		show()


func force_controller(force: bool) -> void:
	for c in hint_container.get_children():
		if c is ActionIcon:
			(c as ActionIcon).joypad_mode = (
				ActionIcon.JoypadMode.FORCE_JOYPAD
				if force
				else ActionIcon.JoypadMode.FORCE_KEYBOARD
			)


func add_input_hint(action: StringName, label: String) -> void:
	if _has_child(action + "[^_]?*") != null:
		return
	var action_icon := ActionIcon.new()
	action_icon.name = action + "Icon"
	action_icon.favor_mouse = false
	action_icon.action_name = action
	action_icon.custom_minimum_size = Vector2(48.0, 48.0)
	hint_container.add_child(action_icon)
	var action_label := Label.new()
	action_label.label_settings = LabelSettings.new()
	action_label.label_settings.font = label_font
	action_label.label_settings.font_size = 24
	action_label.name = action + "Label"
	action_label.text = label
	hint_container.add_child(action_label)
	hide_childs = false


func remove_input_hint(action: String) -> void:
	var action_icon: ActionIcon = _has_child(action + "Icon")
	if action_icon == null:
		return
	hint_container.remove_child(action_icon)
	action_icon.queue_free()
	var action_label: Label = _has_child(action + "Label")
	if action_label == null:
		return
	hint_container.remove_child(action_label)
	action_label.queue_free()


func hide_all() -> void:
	hide_childs = true
	move_blendout.paused = true
	for child: Control in hint_container.get_children():
		child.hide()


func show_all() -> void:
	hide_childs = false
	move_blendout.paused = false
	for child: Control in hint_container.get_children():
		child.show()


func _has_child(action: String) -> Control:
	for child in hint_container.get_children():
		if child.name.match(action):
			return child
	return null


func change_action_label(action: StringName, label: String) -> void:
	hide_childs = false
	var action_icon: ActionIcon = _has_child(action + "Icon")
	var action_label: Label = _has_child(action + "Label")
	if action_label:
		action_label.text = label
		action_label.show()
	if action_icon:
		action_icon.show()
	else:
		add_input_hint(action, label)

func _on_move_blendout_timeout() -> void:
	if !hide_childs && _has_child("move_upIcon"):
		remove_input_hint("move_up")
		remove_input_hint("move_down")
		remove_input_hint("move_left")
		remove_input_hint("move_right")
		add_input_hint("move_run", "Run")
		add_input_hint("item_next", "Next Item")
		add_input_hint("item_prev", "Previous Item")
		move_blendout.start(10.0)
	elif !hide_childs:
		remove_input_hint("move_run")
		remove_input_hint("item_next")
		remove_input_hint("item_prev")
