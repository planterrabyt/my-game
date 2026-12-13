extends Camera2D

var x_bounds = Global.x_bound / 1.5
var y_bounds = Global.y_bound / 1.5

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(_delta: float) -> void:
	#if not Global.dead:
	var mouse = get_global_mouse_position()
	self.offset = Vector2(clamp(mouse.x/2,-x_bounds,x_bounds),clamp(mouse.y/2,-y_bounds,y_bounds))
	#else:
	#	pass
