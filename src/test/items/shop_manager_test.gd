# GdUnit generated TestSuite
class_name ShopManagerTest
extends GdUnitTestSuite
@warning_ignore('unused_parameter')
@warning_ignore('return_value_discarded')

# TestSuite generated from
# gdlint: disable = constant-name
const __source = 'res://items/shop_manager.gd'


func test_can_buy_is_true_if_player_has_more_ap() -> void:
	var man: ShopManager = auto_free(ShopManager.new())
	man.shop_items = [
		auto_free(ShopItemData.new(ItemData.new(0), 10)),
		auto_free(ShopItemData.new(ItemData.new(1), 20)),
		auto_free(ShopItemData.new(ItemData.new(2), 30))
	]

	Global.player = auto_free(PlayerCharacter.new())
	Global.player.academy_points = auto_free(AcademyPoints.new())
	Global.player.academy_points.value = 15

	assert_bool(man.can_buy(0)).is_true()

func test_can_buy_is_true_if_player_has_exact_ap() -> void:
	var man: ShopManager = auto_free(ShopManager.new())
	man.shop_items = [
		auto_free(ShopItemData.new(ItemData.new(0), 10)),
		auto_free(ShopItemData.new(ItemData.new(1), 20)),
		auto_free(ShopItemData.new(ItemData.new(2), 30))
	]

	Global.player = auto_free(PlayerCharacter.new())
	Global.player.academy_points = auto_free(AcademyPoints.new())
	Global.player.academy_points.value = 20

	assert_bool(man.can_buy(1)).is_true()

func test_can_buy_is_false_if_player_has_less_ap() -> void:
	var man: ShopManager = auto_free(ShopManager.new())
	man.shop_items = [
		auto_free(ShopItemData.new(ItemData.new(0), 10)),
		auto_free(ShopItemData.new(ItemData.new(1), 20)),
		auto_free(ShopItemData.new(ItemData.new(2), 30))
	]

	Global.player = auto_free(PlayerCharacter.new())
	Global.player.academy_points = auto_free(AcademyPoints.new())
	Global.player.academy_points.value = 15

	assert_bool(man.can_buy(1)).is_false()

func test_can_buy_is_false_if_player_has_no_ap() -> void:
	var man: ShopManager = auto_free(ShopManager.new())
	man.shop_items = [
		auto_free(ShopItemData.new(ItemData.new(0), 10)),
		auto_free(ShopItemData.new(ItemData.new(1), 20)),
		auto_free(ShopItemData.new(ItemData.new(2), 30))
	]

	Global.player = auto_free(PlayerCharacter.new())
	Global.player.academy_points = auto_free(AcademyPoints.new())
	Global.player.academy_points.value = 0

	assert_bool(man.can_buy(0)).is_false()

func test_can_buy_is_false_if_no_items() -> void:
	var man: ShopManager = auto_free(ShopManager.new())

	Global.player = auto_free(PlayerCharacter.new())
	Global.player.academy_points = auto_free(AcademyPoints.new())
	Global.player.academy_points.value = 15

	assert_bool(man.can_buy(0)).is_false()

func test_can_buy_no_error_if_invalid_id() -> void:
	var man: ShopManager = auto_free(ShopManager.new())
	man.shop_items = [
		auto_free(ShopItemData.new(ItemData.new(0), 10)),
		auto_free(ShopItemData.new(ItemData.new(1), 20)),
		auto_free(ShopItemData.new(ItemData.new(2), 30))
	]

	Global.player = auto_free(PlayerCharacter.new())
	Global.player.academy_points = auto_free(AcademyPoints.new())
	Global.player.academy_points.value = 15

	assert_error(func() -> void: man.can_buy(-1)).is_success()

func test_can_buy_is_false_if_invalid_id() -> void:
	var man: ShopManager = auto_free(ShopManager.new())
	man.shop_items = [
		auto_free(ShopItemData.new(ItemData.new(0), 10)),
		auto_free(ShopItemData.new(ItemData.new(1), 20)),
		auto_free(ShopItemData.new(ItemData.new(2), 30))
	]

	Global.player = auto_free(PlayerCharacter.new())
	Global.player.academy_points = auto_free(AcademyPoints.new())
	Global.player.academy_points.value = 15

	assert_bool(man.can_buy(-1)).is_false()


func test_buy_does_not_error_with_invalid_id() -> void:
	var man: ShopManager = auto_free(ShopManager.new())
	man.shop_items = [
		auto_free(ShopItemData.new(ItemData.new(0), 10)),
		auto_free(ShopItemData.new(ItemData.new(1), 20)),
		auto_free(ShopItemData.new(ItemData.new(2), 30))
	]
	print(man.shop_items.size())
	Global.player = auto_free(PlayerCharacter.new())
	Global.player.academy_points = auto_free(AcademyPoints.new())
	Global.player.academy_points.value = 15

	assert_error(func () -> void: man.buy(-1)).is_success()

func test_buy_does_nothing_with_invalid_id() -> void:
	var man: ShopManager = auto_free(ShopManager.new())
	man.shop_items = [
		auto_free(ShopItemData.new(ItemData.new(0), 10)),
		auto_free(ShopItemData.new(ItemData.new(1), 20)),
		auto_free(ShopItemData.new(ItemData.new(2), 30))
	]

	Global.player = auto_free(PlayerCharacter.new())
	Global.player.academy_points = auto_free(AcademyPoints.new())
	Global.player.academy_points.value = 15

	man.buy(-1)

	assert_array(man.delivery_queue).is_empty()
	assert_int(Global.player.academy_points.value).is_equal(15)

func test_buy_does_nothing_when_player_has_not_enough_ap() -> void:
	var man: ShopManager = auto_free(ShopManager.new())
	man.shop_items = [
		auto_free(ShopItemData.new(ItemData.new(0), 10)),
		auto_free(ShopItemData.new(ItemData.new(1), 20)),
		auto_free(ShopItemData.new(ItemData.new(2), 30))
	]

	Global.player = auto_free(PlayerCharacter.new())
	Global.player.academy_points = auto_free(AcademyPoints.new())
	Global.player.academy_points.value = 15

	man.buy(1)

	assert_array(man.delivery_queue).is_empty()
	assert_int(Global.player.academy_points.value).is_equal(15)


func test_buy_does_add_item_to_item_queue_on_success() -> void:
	var man: ShopManager = auto_free(ShopManager.new())
	man.shop_items = [
		auto_free(ShopItemData.new(ItemData.new(0), 10)),
		auto_free(ShopItemData.new(ItemData.new(1), 20)),
		auto_free(ShopItemData.new(ItemData.new(2), 30))
	]

	Global.player = auto_free(PlayerCharacter.new())
	Global.player.academy_points = auto_free(AcademyPoints.new())
	Global.player.academy_points.value = 31
	man.delivery_timer = auto_free(Timer.new())

	man.buy(2)

	assert_array(man.delivery_queue).has_size(1)
	assert_int(man.delivery_queue[0].id).is_equal(2)

func test_buy_removes_ap_from_player_on_success() -> void:
	var man: ShopManager = auto_free(ShopManager.new())
	man.shop_items = [
		auto_free(ShopItemData.new(ItemData.new(0), 10)),
		auto_free(ShopItemData.new(ItemData.new(1), 20)),
		auto_free(ShopItemData.new(ItemData.new(2), 30))
	]

	Global.player = auto_free(PlayerCharacter.new())
	Global.player.academy_points = auto_free(AcademyPoints.new())
	Global.player.academy_points.value = 31
	man.delivery_timer = auto_free(Timer.new())

	man.buy(2)

	assert_int(Global.player.academy_points.value).is_equal(1)
