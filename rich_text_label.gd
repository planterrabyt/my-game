extends RichTextLabel
var last = Global.current_level

func _ready() -> void:
	text = str(Global.current_level)
	last = Global.current_level
func _process(_delta: float) -> void:
	if Global.dead: 
		text = "X"
		var timer = get_tree().create_timer(0.4)
		await timer.timeout
		text = str(Global.current_level)
		last = Global.current_level
	if last!= Global.current_level:
		text = str(Global.current_level)
		last = Global.current_level
