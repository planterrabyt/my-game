extends Node

var center = Vector2(0,0)
var x_bound = 1600
var y_bound = 850

var dead = false
var current_level = 1

var staytime = 8 + clampf(current_level * 0.35,0,9.5)

func player_death():
	
	
	print("YOU DIEEEDDDDDD")
	dead = true
	if current_level>1:
		current_level -= 1
	#var tween := create_tween()
	#tween.tween_property(Engine, "time_scale", 0.01, 1.0)
	#tween.set_speed_scale(1.0 / Engine.time_scale)
