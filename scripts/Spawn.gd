extends Node2D

@onready var roundtimer = $roundtimer
@onready var clicktimer = $clicktimer
@onready var enemytimer = $enemytimer
@onready var arrowspace = $CanvasLayer
@onready var tcheck = $RichTextLabel2
@onready var tcheck2 = $RichTextLabel3
@onready var square = $Square
@onready var paper = $Frame0000
@onready var winnertext = $YouWin
var arrow = preload("res://scenes/arrow.tscn")
var normal_button = preload("res://scenes/button.tscn")
var moving_button = preload("res://scenes/moving_button.tscn")
var no_touch_rect = preload("res://scenes/no_touch_rect.tscn")
var evilbutton = preload("res://scenes/evil_button.tscn")
var spinner = preload("res://scenes/spinner.tscn")
var lazar = preload("res://scenes/lazar.tscn")
var follower = preload("res://scenes/follower.tscn")

var clickers = []
var nots = []

@onready var buttontut = $Tutorials/Buttontut
@onready var movbuttontut = $Tutorials/MovingButton
@onready var nototrect = $Tutorials/no_touch_rect_tut
@onready var spinnertut = $Tutorials/Spinnertut
@onready var beamtut = $Tutorials/Beam_tut
@onready var eviltut = $Tutorials/Evil_Tut
var clickpool = []
var nopool = []
var active = []
var followers = []

var ori1 = Vector2(2500,1000)
var ori2 = Vector2(-25,2900)

var poolsize = 75
var currentround = Global.current_level
var roundtime = 15.0
var clicker_CD =1.0
var no_T_CD = 2.0
var tutoriallevel = false

var tut1= false
var tut2= false
var tut3= false
var tut4= false
var tut5= false
var tut6= false



var db = false
func _process(_delta: float) -> void:
	tcheck.text = str(roundtimer.time_left)
	tcheck2.text = str(roundtimer.time_left)
	if Global.dead and not db:
		if them:
			followers[0].position = ori1
			followers[1].position = ori2
		no_T_CD = 2.0
		poolsize = 75
		db = true
		square.modulate = Color.RED
		paper.modulate = Color.RED
		_round_timeout()
		


func stop_all():
	roundtimer.stop()
	clicktimer.stop()
	enemytimer.stop()
func start_all():
	roundtimer.start()
	clicktimer.start()
	enemytimer.start()	

var them = false
func poolparty():
	tutoriallevel = false
	if not Global.current_level == 11:
		roundtime = 15 + 5.0 * (Global.current_level - 2)
	else: roundtime = 120
	
	print ("time ",roundtime)
	if Global.current_level == 1:
		if not tut1:
			
			tutoriallevel = true
		clickers = [normal_button]
		nots = []
		
		roundtime = 15
		
	elif Global.current_level == 2:
		if not tut2:
			
			tutoriallevel = true
		clickers = [normal_button,moving_button]
		nots = []
		 
		roundtime = 20
		
	elif Global.current_level == 3:
		if not tut3:
			
			tutoriallevel = true
		clickers = [normal_button,moving_button]
		nots = [no_touch_rect]
		
		roundtime =25
		
	elif Global.current_level ==4:
		if not tut4:
			
			tutoriallevel = true
		clickers = [normal_button,moving_button,spinner]
		nots = [no_touch_rect]
		
		roundtime = 30
	
	elif Global.current_level ==5:
		if not tut5:
			
			tutoriallevel = true
		
		clickers = [normal_button,moving_button,spinner]
		nots = [no_touch_rect,lazar]
		
	elif Global.current_level == 6:
		if not tut6:
			
			tutoriallevel = true
		
		clickers = [normal_button,moving_button,spinner,evilbutton]
		nots = [no_touch_rect,lazar]
		poolsize += round(Global.current_level * 1.5)
		no_T_CD *= (5.0 / Global.current_level)
		
	elif Global.current_level < 11 and Global.current_level > 6:
		clickers = [normal_button,moving_button,spinner,evilbutton]
		nots = [no_touch_rect,lazar]
		poolsize += round(Global.current_level * 1.5)
		no_T_CD *= (5.0 / Global.current_level)
		
		
		
	elif Global.current_level ==11:
		winnertext.visible = false	
		clickers = [normal_button,moving_button,spinner]
		nots = [lazar]
		if not them:
			var newfollower = follower.instantiate()
			newfollower.position = Vector2(2500,1000)
			
			self.add_child(newfollower)
			var newfollowe2r = follower.instantiate()
			newfollowe2r.position = Vector2(-2555,-500)
			self.add_child(newfollowe2r)
			followers.append(newfollowe2r)
			followers.append(newfollower)
			them = true
		no_T_CD /= 4
		roundtime = 120
	elif Global.current_level >= 12:
		winnertext.visible = true
		clickers = [normal_button]
		nots = [lazar]
		no_T_CD /=20
	var i = 0
	if not clickers.is_empty():
		while i<=poolsize:
			var it = clickers.pick_random().instantiate()
			
			it.position = Vector2(3000,3000)
			
			spawnarrow(it)
			
			self.add_child(it)
			
			clickpool.append(it)
			active.append(it)
			
			if not nots.is_empty():
				var it2 = nots.pick_random().instantiate()
				it2.position = Vector2(3000,3000)
				self.add_child(it2)
				nopool.append(it2)
				active.append(it2)
			i += 1
			

func round_start():
	roundtimer.wait_time = roundtime
	clicktimer.wait_time = clicker_CD
	enemytimer.wait_time = no_T_CD
	if tutoriallevel:
			if Global.current_level == 1:
				tut1 = true
				var tween := create_tween()
				buttontut.visible = true
				tween.tween_property(buttontut, "modulate:a", 1, 0.5)
				var timer = get_tree().create_timer(3.0)
				await timer.timeout
				var tween2 := create_tween()
				tween2.tween_property(buttontut, "modulate:a", 0, 0.35)
				await  tween2.finished
				buttontut.visible = false
			if Global.current_level == 2:
				tut2 = true
				movbuttontut.visible = true
				var tween := create_tween()
				tween.tween_property(movbuttontut, "modulate:a", 1, 0.5)
				var timer = get_tree().create_timer(3.0)
				await timer.timeout
				var tween2 := create_tween()
				tween2.tween_property(movbuttontut, "modulate:a", 0, 0.35)
				await  tween2.finished
				movbuttontut.visible = false
			if Global.current_level == 3:
				tut3 = true
				nototrect.visible = true
				var tween := create_tween()
				tween.tween_property(nototrect, "modulate:a", 1, 0.5)
				var timer = get_tree().create_timer(3.0)
				await timer.timeout
				var tween2 := create_tween()
				tween2.tween_property(nototrect, "modulate:a", 0, 0.35)
				await  tween2.finished
				nototrect.visible = false
			if Global.current_level == 4:
				tut4 = true
				spinnertut.visible = true
				var tween := create_tween()
				tween.tween_property(spinnertut, "modulate:a", 1, 0.5)
				var timer = get_tree().create_timer(3.0)
				await timer.timeout
				var tween2 := create_tween()
				tween2.tween_property(spinnertut, "modulate:a", 0, 0.35)
				await  tween2.finished
				spinnertut.visible = false
			if Global.current_level == 5:
				tut5 = true
				beamtut.visible = true
				var tween := create_tween()
				tween.tween_property(beamtut, "modulate:a", 1, 0.5)
				var timer = get_tree().create_timer(3.0)
				await timer.timeout
				var tween2 := create_tween()
				tween2.tween_property(beamtut, "modulate:a", 0, 0.35)
				await  tween2.finished
				beamtut.visible = false
			if Global.current_level == 6:
				tut6 = true
				eviltut.visible = true
				var tween := create_tween()
				tween.tween_property(eviltut, "modulate:a", 1, 0.5)
				var timer = get_tree().create_timer(3.0)
				await timer.timeout
				var tween2 := create_tween()
				tween2.tween_property(eviltut, "modulate:a", 0, 0.35)
				await  tween2.finished
				eviltut.visible = false
			
			
			
	roundtimer.start()
	clicktimer.start()
	enemytimer.start()
	print("round ",Global.current_level)

func _ready() -> void:
	
	poolparty()
	round_start()
	
	roundtimer.timeout.connect(_round_timeout)
	clicktimer.timeout.connect(_clicker_timeout)
	enemytimer.timeout.connect(_enemy_timeout)
	
	
func getrandompos():
	var location = Vector2(randi_range(-Global.x_bound,Global.x_bound),randi_range(-Global.y_bound,Global.y_bound))
	return location
	
func _round_timeout():
	for n in nopool:
		if is_instance_valid(n): n.queue_free()
	for c in clickpool:
		if is_instance_valid(c): c.queue_free()
	for a in active:
		if is_instance_valid(a): a.queue_free()
	nopool.clear()
	clickpool.clear()
	active.clear()
	if not Global.dead:
		Global.current_level += 1
	poolparty()
	
	stop_all()
	if not Global.dead:
		var timer = get_tree().create_timer(1.0)
		await timer.timeout
	
		
	if Global.dead:
		var timer = get_tree().create_timer(0.8)
		await timer.timeout
		square.modulate = Color.WHITE
		paper.modulate = Color.WHITE
		paper.modulate.a = 0.35
	
	round_start()
	db = false
	Global.dead = false
func spawnarrow(scene):
	var a = arrow.instantiate()
	a.target = scene
	self.add_child(a)
	
func _clicker_timeout():
	if clickpool.is_empty():
		return
	var scene = clickpool.pop_front()
	scene.enable_me()
	scene.position = getrandompos()
	
	
func _enemy_timeout():
	if nopool.is_empty():
		return
	var scene = nopool.pop_front()
	scene.enable_me()
