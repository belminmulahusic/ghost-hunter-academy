# GdUnit generated TestSuite
class_name ExorcismEffectTest
extends GdUnitTestSuite
@warning_ignore("unused_parameter")
@warning_ignore("return_value_discarded")

# gdlint: disable = constant-name
# TestSuite generated from
const __source = "res://items/exorcism_items/exorcism_effect.gd"


func test_execute_does_not_hit_when_wrong_item() -> void:
	Global.player = auto_free(PlayerCharacter.new())
	Global.player.ghost_is_in_range = true
	var room: Room = auto_free(Room.new(0, Vector2.ZERO, null, []))
	Global.player_room = room
	Global.ghost_room = room
	Global.ghost = auto_free(GhostMain.new())
	var ghost: Ghost = auto_free(Ghost.new("TestGeist", 2, 1.3, Vector2(-8, -1)))
	ghost.exorcism_item = "TestItem"
	Global.ghost.ghost_object = ghost
	var item: Item = auto_free(
		Item.new(
			"OtherTestItem",
			null,
			auto_free(ExorcismEffect.new()) as ItemEffect,
			ItemManager.ItemType.USEABLE
		)
	)

	var actual := (item.effect as ExorcismEffect).can_ghost_be_damaged()

	assert_bool(actual).is_false()


func test_execute_does_not_hit_when_wrong_room() -> void:
	Global.player = auto_free(PlayerCharacter.new())
	Global.player.ghost_is_in_range = true
	Global.player_room = auto_free(Room.new(0, Vector2.ZERO, null, []))
	Global.ghost_room = auto_free(Room.new(0, Vector2.ZERO, null, []))
	Global.ghost = auto_free(GhostMain.new())
	var ghost: Ghost = auto_free(Ghost.new("TestGeist", 2, 1.3, Vector2(-8, -1)))
	ghost.exorcism_item = "TestItem"
	Global.ghost.ghost_object = ghost
	var item: Item = auto_free(
		Item.new(
			"TestItem",
			null,
			auto_free(ExorcismEffect.new()) as ItemEffect,
			ItemManager.ItemType.USEABLE
		)
	)

	var actual := (item.effect as ExorcismEffect).can_ghost_be_damaged()

	assert_bool(actual).is_false()


func test_execute_does_not_hit_when_out_of_range() -> void:
	Global.player = auto_free(PlayerCharacter.new())
	Global.player.ghost_is_in_range = false
	var room: Room = auto_free(Room.new(0, Vector2.ZERO, null, []))
	Global.player_room = room
	Global.ghost_room = room
	Global.ghost = auto_free(GhostMain.new())
	var ghost: Ghost = auto_free(Ghost.new("TestGeist", 2, 1.3, Vector2(-8, -1)))
	ghost.exorcism_item = "TestItem"
	Global.ghost.ghost_object = ghost
	var item: Item = auto_free(
		Item.new(
			"TestItem",
			null,
			auto_free(ExorcismEffect.new()) as ItemEffect,
			ItemManager.ItemType.USEABLE
		)
	)

	var actual := (item.effect as ExorcismEffect).can_ghost_be_damaged()

	assert_bool(actual).is_false()


func test_execute_does_hit_when_conditions_met() -> void:
	Global.player = auto_free(PlayerCharacter.new())
	Global.player.ghost_is_in_range = true
	var room: Room = auto_free(Room.new(0, Vector2.ZERO, null, []))
	Global.player_room = room
	Global.ghost_room = room
	Global.ghost = auto_free(GhostMain.new())
	var ghost: Ghost = auto_free(Ghost.new("TestGeist", 2, 1.3, Vector2(-8, -1)))
	ghost.exorcism_item = "TestItem"
	Global.ghost.ghost_object = ghost
	var item: Item = auto_free(
		Item.new(
			"TestItem",
			null,
			auto_free(ExorcismEffect.new()) as ItemEffect,
			ItemManager.ItemType.USEABLE
		)
	)

	var actual := (item.effect as ExorcismEffect).can_ghost_be_damaged()

	assert_bool(actual).is_true()
