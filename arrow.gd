extends Node2D

var target: Node2D

@onready var bar = $TextureProgressBar
var bartimer:SceneTreeTimer
var act = false
func _process(_delta):
	if not is_instance_valid(target):
		queue_free()
		return
		
	var mouse = get_global_mouse_position()
	var disx = abs(mouse.x-target.global_position.x)/2
	var disy = abs(mouse.y-target.global_position.y)/2
	var complete = target.get("complete")
	var enabled = target.get("enabled")
	if enabled and not act:
		act = true
		
		bartimer = get_tree().create_timer(Global.staytime)
		bar.max_value = Global.staytime * 10
	if abs(disx) < 600.0 and abs(disy) < 470.0 or complete:
		
		visible = false
	else: visible = true
	
	var clm = clampf(mouse.distance_to(target.global_position)/750,2.0,3.0)
	scale = Vector2(clm,clm)
	global_position = (mouse+(target.global_position))/2
	look_at(target.global_position)
	if bartimer == null: return
	if enabled and not complete:
		bar.value =Global.staytime * 10 - bartimer.time_left * 10
