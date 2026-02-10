extends Label3D
## A success indicator, that will fade out of view.
##
## Once instantiated and added to scene tree, the indicator will float towards positive y while reducing opacity. It will then free itself.

@export var float_distance = 4.0    
@export var duration = 1.0             
@export var fade_out = true

var _time := 0.0
var _start_pos := Vector3.ZERO

func init(start_position: Vector3, color: Color, label_text: String) -> void: ## Initializes the indicator with a starting postion, a color and a text to be displayed.
	_start_pos = start_position
	modulate = color
	self.text = label_text
	set_process(true)

func _ready():
	pass

func _process(delta):
	_time += delta
	var t = _time/duration
	if _time >= duration:
		queue_free()
		return
	# Move upward
	global_position = _start_pos + Vector3(0, float_distance * t, 0)
	# Fade out 
	if fade_out:
		var fade = 1.0 - t
		modulate.a = fade
