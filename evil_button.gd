extends Node2D

var inside = false
var clicking = false
@onready var elipse = $Elipse
@onready var origscale = self.scale
@onready var detext = $VisibleOnScreenEnabler2D
@onready var bar = $TextureProgressBar
@onready var clickon = $clickon
@onready var clickoff = $clickoff
var lazar = preload("res://scenes/lazar.tscn")
var bartimer:SceneTreeTimer
var onscreen = false
var enabled = false
func _on_visible_on_screen_enabler_2d_screen_exited() -> void:
	onscreen = false	
func _on_visible_on_screen_enabler_2d_screen_entered() -> void:
	onscreen = true	

var complete = false

func _ready() -> void:
	var scalel = randf_range(0.8,2.0)
	scale *= scalel
	origscale *= scalel
func enable_me():
	enabled = true
	bartimer = get_tree().create_timer(Global.staytime+2)
	bar.max_value = Global.staytime * 10
	self.add_to_group("clickers")
	var timer = get_tree().create_timer(Global.staytime+2)
	await timer.timeout
	if not complete:
		Global.player_death()

func _process(_delta: float) -> void:
	if bartimer == null: return
	if enabled and not complete:
		bar.value = Global.staytime * 10 - bartimer.time_left * 10

func _on_area_2d_mouse_entered() -> void:
	self.scale *= 1.1
	inside = true
	

func _on_area_2d_mouse_exited() -> void:
	if not clicking:
		self.scale = origscale
		inside = false
	



func _on_area_2d_input_event(_viewport: Node, event: InputEvent, _shape_idx: int) -> void:
	if event is InputEventMouseButton:
		if event.button_index == MOUSE_BUTTON_LEFT and event.pressed:
			clickon.pitch_scale = randf_range(0.85,1.05)
			clickon.play()
			clicking = true
			self.scale = origscale * 0.8
		
			
			
func _input(event: InputEvent) -> void:
	if event is InputEventMouseButton:
		if event.button_index == MOUSE_BUTTON_LEFT and clicking and event.is_released():
			#clickoff.pitch_scale = randf_range(0.85,1.05)
			
			clicking = false
			complete = true
			if not inside:	
				self.scale = origscale
			else: self.scale = origscale * 1.1
			elipse.modulate = Color.GREEN
			var timer = get_tree().create_timer(.5)
			await timer.timeout
			self.remove_from_group("clickers")
			var laz = lazar.instantiate()
			self.get_parent().add_child(laz)
			laz.enable_me()
			var laz2 = lazar.instantiate()
			self.get_parent().add_child(laz2)
			laz2.enable_me()
					
			$".".queue_free()
			
	
