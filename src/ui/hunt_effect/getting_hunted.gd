class_name GettingHuntedText

extends Label

var prim_color : Color = Color(1,0,0)
var sec_color : Color= Color(1,1,0)
var blink_timer: float = 0.0
var blink_interval: float = 0.5
var is_prim: bool = true


func _ready() -> void:
	self.modulate = prim_color
	var timer : Timer = Timer.new()
	timer.wait_time = 3.0
	timer.one_shot = true
	add_child(timer)
	timer.start()
	await timer.timeout
	queue_free()

func _process(delta: float) -> void:
	blink_timer += delta
	if blink_timer >= blink_interval:
		is_prim = !is_prim
		update_color()
		blink_timer = 0.0

func update_color() -> void:
	if is_prim:
		self.modulate = prim_color
	else:
		print("Set green")
		self.modulate = sec_color
