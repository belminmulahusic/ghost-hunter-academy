class_name Item

var name: String
var texture: Texture
var ui_scene: Control
var effect: String
var type: ItemManager.ItemType

func _init(n: String, t: Texture, ui: PackedScene, e: String, it: ItemManager.ItemType) -> void:
	name = n
	texture = t
	if ui:
		ui_scene = ui.instantiate()
	effect = e
	type = it
	
func setup() -> void:
	if ui_scene:
		Global.hud.add_child(ui_scene)
	
func activate() -> void:
	pass
	
func teardown() -> void:
	if ui_scene:
		Global.hud.remove_child(ui_scene)

func process() -> void:
	pass
