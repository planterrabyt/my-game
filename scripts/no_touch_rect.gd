extends Node2D


var side = randi_range(1,4)
var velocity = Vector2(0,0)
@onready var area = $Area2D
var enabled = false


func enable_me():
	scale*= randf_range(0.8,1.8)
	var force = randf_range(300,500)
	enabled = true	
	if side == 1:#l
		self.global_position = Vector2(-2800,randf_range(-800,800))
		velocity = Vector2(1,0) * force
	elif side == 2:#r
		self.global_position = Vector2(2800,randf_range(-800,800))
		velocity = Vector2(-1,0) * force
	elif side == 3:#u
		self.global_position = Vector2(randf_range(-1500,1500),2800)
		velocity = Vector2(0,-1) * force
	elif side == 4:#d
		self.global_position = Vector2(randf_range(-1600,1600),-2800)
		velocity = Vector2(0,1) * force
	



func _process(delta: float) -> void:

	if side != 0 and enabled:
		self.global_position += velocity * delta
	if enabled:
		if area.get_node("CollisionShape2D").shape.get_rect().has_point(
			area.to_local(get_global_mouse_position())):
			enabled = false
			Global.player_death()
