extends Node2D

@onready var area = $Area2D
@onready var realbeam = $Line
@onready var warning = $Warning
@onready var thud = $thud
var startup = 1.0
var enabled = false
var killzone = false

func enable_me():
	scale*= randf_range(0.8,1.2)
	enabled = true
	self.position = Vector2(randi_range(-1400,1400),randi_range(-800,800))
	self.rotate(deg_to_rad(randf_range(0,180)))
	var tween := create_tween()
	tween.tween_property(warning, "modulate:a", 1, 1.0)
	await tween.finished
	thud.pitch_scale += randf_range(-0.15,0.15)
	thud.play()
	realbeam.visible = true
	killzone = true	
	var timer = get_tree().create_timer(0.2)
	await timer.timeout
	killzone = false
	var tweena := create_tween()
	tweena.set_trans(Tween.TRANS_CUBIC)
	tweena.set_ease(Tween.EASE_OUT)
	tweena.tween_property(self, "scale:x",0.01 , 0.5)
	await tweena.finished
	self.queue_free()
func _process(_delta: float) -> void:
	if enabled and killzone:
		if area.get_node("CollisionShape2D").shape.get_rect().has_point(
			area.to_local(get_global_mouse_position())):
			enabled = false
			Global.player_death()
