extends Node2D

@onready var timer = $Timer
@onready var timer2 = $Timer2
@onready var area = $Area2D
var speed = 500
var juke = false
var offset = Vector2(randf_range(-600,600),randf_range(-600,600))
func _ready() -> void:
	timer.start()
	timer.wait_time += randf_range(0.0,1.0)
	timer.timeout.connect(_on_timeout)
	timer2.start()
	timer2.timeout.connect(_on_timeout2)
	
# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	var inside = 100
	if global_position.distance_to(get_global_mouse_position()) <= inside:
		Global.player_death()
	var mouse = get_global_mouse_position()
	if juke:
		self.global_position = self.global_position.move_toward(mouse,delta*speed)
	else:
		self.global_position = self.global_position.move_toward(mouse + offset,delta*speed)
func _on_timeout2():
	juke = not juke
	
	offset = Vector2(randf_range(-600,600),randf_range(-600,600))
	timer2.start()
func _on_timeout():
	
	speed = 800
	var t = get_tree().create_timer(1)
	await t.timeout
	speed = 300
	var t2 = get_tree().create_timer(1)
	await t2.timeout
	speed = 600
	var t3 = get_tree().create_timer(1)
	await t3.timeout
	speed = 100
	
	timer.start()
