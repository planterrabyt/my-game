extends Node2D
func _ready() -> void:
	
	var scalel = randf_range(1.0,1.5)
	scale *= scalel
	
	
	prev_rot = rigidbody.rotation

@onready var rigidbody = $RigidBody2D
@onready var area = $RigidBody2D/Area2D
@onready var elipse = $RigidBody2D/Elipse
@onready var circle = $RigidBody2D/Cricle2
@onready var bar = $TextureProgressBar
@onready var clickon = $clickon
@onready var clickoff = $clickoff
@onready var origscale2 = $RigidBody2D/Cricle2.scale
@onready var origscale = $RigidBody2D/Elipse.scale
@onready var largerscale = origscale * 1.2
@onready var smallerscale = origscale * 0.9
var clicking = false
var inside = false
var forc = 5000
@onready var detext = $VisibleOnScreenEnabler2D
var onscreen = false
func _on_visible_on_screen_enabler_2d_screen_exited() -> void:
	onscreen = false	
func _on_visible_on_screen_enabler_2d_screen_entered() -> void:
	onscreen = true		

var prev_rot = 0.0
var percent_rot = 0.0
var prev_direct = 0
var enabled = false
var complete = false
#man i had to look up so much stuff to figure out how to count rotations
var bartimer: SceneTreeTimer
func enable_me():
	enabled = true
	bartimer = get_tree().create_timer(Global.staytime)
	bar.max_value = Global.staytime * 10
	self.add_to_group("clickers")
	var timer = get_tree().create_timer(Global.staytime+1)
	
	await timer.timeout
	if not complete:
		Global.player_death()
		print("ButtonDeath")


func _process(_delta: float) -> void:
	if bartimer == null: return
	if enabled and not complete:
		bar.value =Global.staytime * 10 - bartimer.time_left * 10

		

func _on_area_2d_mouse_entered() -> void:
	elipse.scale = largerscale
	circle.scale = origscale2 * 1.2
	inside = true

func _on_area_2d_mouse_exited() -> void:
	elipse.scale = origscale
	circle.scale = origscale2
	inside = false
func _on_area_2d_input_event(_viewport: Node, event: InputEvent, _shape_idx: int) -> void:
	if event is InputEventMouseButton:
		if event.button_index == MOUSE_BUTTON_LEFT and event.pressed:
			
			clicking = true
			if inside:
				clickon.play()
				clickon.pitch_scale = randf_range(0.95,1.05)
		
			
	
func _input(event: InputEvent) -> void:
	if event is InputEventMouseButton:
		if event.button_index == MOUSE_BUTTON_LEFT and event.is_released():
			clicking = false	
			
func _physics_process(_delta: float) -> void:
	var current_rot = rigidbody.rotation
	var changed_rot = wrapf(current_rot-prev_rot,-PI,PI)
	prev_rot = current_rot
	
	var direc = sign(changed_rot)
	if abs(changed_rot) < 0.0001:
		changed_rot = 0
	if prev_direct != 0 and direc != prev_direct:
		percent_rot = 0.0
	prev_direct = direc
	percent_rot += abs(changed_rot)
	if int(percent_rot / TAU) >= 1:
		complete = true
		elipse.modulate = Color.GREEN
		rigidbody.freeze = true
		await get_tree().create_timer(.5).timeout
		self.remove_from_group("clickers")
		$".".queue_free()
	if clicking: 
		circle.scale = origscale2*1.2
		elipse.scale = largerscale
		var mouse = get_global_mouse_position() 
		var vect = Vector2(mouse-rigidbody.global_position).normalized() * forc
		rigidbody.apply_force(-vect,-(elipse.global_position - rigidbody.global_position))
		
	
	
