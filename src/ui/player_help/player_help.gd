extends Control

@onready var close: TextureButton = $PanelBackground/Close

@onready var ghost_sprite: AnimatedSprite2D = %GhostSprite
@onready var ghost_box: Control = $PanelBackground/OuterMargin/Container/Content/InnerMargin/Ghost/Container/Second/Right/GhostBox

@onready var goals_topic: Label = %GoalsTopic
@onready var phone_topic: Label = %PhoneTopic
@onready var backpack_topic: Label = %BackpackTopic
@onready var emf_topic: Label = %EMFTopic
@onready var thermometer_topic: Label = %ThermometerTopic
@onready var ghost_aggro_topic: Label = %GhostAggroTopic
@onready var hiding_topic: Label = %HidingTopic
@onready var exorcism_topic: Label = %ExorcismTopic

@onready var goals_content: Control = %GoalsContent
@onready var phone_content: Control = %PhoneContent
@onready var backpack_content: Control = %BackpackContent
@onready var emf_content: Control = %EMFContent
@onready var themometer_content: Control = %ThemometerContent
@onready var ghost_content: Control = %GhostContent
@onready var hiding_content: Control = %HidingContent
@onready var exorcism_content: Control = %ExorcismContent


func _on_ghost_box_draw() -> void:
	if ghost_sprite:
		ghost_sprite.global_position.x = ghost_box.global_position.x + (ghost_box.size.x / 2)
		ghost_sprite.global_position.y = ghost_box.global_position.y + (ghost_box.size.y / 3)
