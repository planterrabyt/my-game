extends Node2D
var bartimer:SceneTreeTimer
var inside = false
var clicking = false
@onready var elipse = $Elipse
@onready var  circle = $Cricle
@onready var detext = $VisibleOnScreenEnabler2D
@onready var bar = $TextureProgressBar
@onready var clickon = $clickon
@onready var clickoff = $clickoff
var onscreen = false
func _on_visible_on_screen_enabler_2d_screen_exited() -> void:
	onscreen = false	
func _on_visible_on_screen_enabler_2d_screen_entered() -> void:
	onscreen = true	
	
func  _ready() -> void:
	
	scale *= randf_range(1.2,1.8)
	
	timer2.start()
	timer2.timeout.connect(_on_timeout)
	timer3.start()
	timer3.timeout.connect(_on_timeout2)



@onready var origscale = $Elipse.scale
@onready var origscale2 = circle.scale

@onready var timer2 = $Timer
@onready var timer3 = $Timer2
@export var complete = false
var i = false
var flight_direction = Vector2(randf_range(-1,1),randf_range(-1,1)).normalized()
var changing = false

func change_dir():
	if not changing:
		changing = true
		flight_direction = Vector2.ZERO
		var timer = get_tree().create_timer(0.3)
		await timer.timeout
		changing = false
	flight_direction = Vector2(randf_range(-1,1),randf_range(-1,1)).normalized()
var enabled = false
func enable_me():
	enabled = true
	bartimer = get_tree().create_timer(Global.staytime)
	bar.max_value = Global.staytime * 10
	self.add_to_group("clickers")
	var timer = get_tree().create_timer(Global.staytime)
	await timer.timeout
	if not complete:
		Global.player_death()
		print("ButtonDeath")




func _on_timeout2():
	if i == false:
		i = true
		self.rotation = .2
	else:
		i = false
		self.rotation = -.2
	
func _on_timeout():
	change_dir()
	
	
func _process(delta: float) -> void:
	if bartimer == null: return
	if enabled and not complete:
		bar.value = Global.staytime * 10 - bartimer.time_left * 10
	if not complete:
		self.global_position = Vector2(clampf(self.global_position.x + flight_direction.x * randi_range(400,800) * delta,-Global.x_bound,Global.x_bound),
		clampf(self.global_position.y + flight_direction.y * randi_range(400,800) * delta,-Global.y_bound,Global.y_bound))
		if abs(self.global_position.x)>= Global.x_bound or abs(self.global_position.y) >= Global.y_bound:
			change_dir()


func _on_area_2d_mouse_entered() -> void:
	circle.scale *= 1.1
	elipse.scale *= 1.1
	inside = true
	

func _on_area_2d_mouse_exited() -> void:
	if not clicking:
		circle.scale = origscale2
		elipse.scale = origscale
		inside = false
	



func _on_area_2d_input_event(_viewport: Node, event: InputEvent, _shape_idx: int) -> void:
	if event is InputEventMouseButton:
		if event.button_index == MOUSE_BUTTON_LEFT and event.pressed:
			clicking = true
			elipse.scale = origscale * 0.8
			circle.scale = origscale2 *0.8
			clickon.play()
			clickon.pitch_scale = randf_range(0.85,1.05)
			
			
func _input(event: InputEvent) -> void:
	if event is InputEventMouseButton:
		if event.button_index == MOUSE_BUTTON_LEFT and clicking and event.is_released():
			#clickoff.play()
			#clickoff.pitch_scale = randf_range(0.85,1.05)
			clicking = false
			complete = true
			if not inside:	
				elipse.scale = origscale
				circle.scale = origscale2
			else: 
				elipse.scale = origscale * 1.1
				circle.scale = origscale2 * 1.1
			elipse.modulate = Color.GREEN
			var timer = get_tree().create_timer(.5)
			await timer.timeout
			self.remove_from_group("clickers")
			$".".queue_free()
			
	
