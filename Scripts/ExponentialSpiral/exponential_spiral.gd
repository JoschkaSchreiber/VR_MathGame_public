extends MeshInstance3D
## A Spiral representing the Graph for f(t)=e^(-st), with s = a + b*i
##
## The spiral will be drawn from 0 to "t_max", being evenly sampled "steps" times.
## "tesselation_angle" defines the maximum angle between adjacent points on the curve. 
## Any angle exceeding this value will cause the curve to be subdivided.
## "real_part" and "imag_part" are the real and imaginary parts of the complex number "s" respectively.
## NOTE: Setting "tesselation_angle" very low will cause the rendered spiral to look more smooth, but may greatly increase the number of vertices.

class_name ExponentialSpiral

@onready var ui: ExponentialSpiralScreen = $ExponentialSpiralScreen
@onready var coordinate_sytem: ExponentialSpiralCoords = $ExponentialSpiralCoords

@export var steps: int = 500
@export var t_max: float = 10.0
@export var _real_part: float = 0
@export var _imag_part: float = 0
@export var tesselation_angle := 0.1
@export var hide_ui := true
@export var draw_coordinate_system := true

var curve: Curve3D

func _ready() -> void:
	if hide_ui:
		ui.hide()
	if draw_coordinate_system:
		coordinate_sytem.draw(2, 2, 10)
	_draw_spiral()

func _draw_spiral():
	curve = Curve3D.new()
	# Calculate vertices
	var step_length = t_max / steps
	for i in steps:
		var t = float(i) * (step_length)
		var exp_factor = exp(-_real_part*t)
		var x = exp_factor * cos(_imag_part * t)
		var y = -exp_factor * sin(_imag_part * t)
		var z = t
		var vertex = Vector3(-x, y, z) # x needs to be negative, since godots x-axis goes from right to left
		curve.add_point(vertex)
	# Tesselate curve
	var vertices := curve.tessellate(5, tesselation_angle)
	#var vertices := curve.tessellate_even_length(5, 0.005)
	print(vertices.size())
	# Create mesh
	var mesh := ImmediateMesh.new()
	var mat := StandardMaterial3D.new()
	mat.shading_mode = BaseMaterial3D.SHADING_MODE_UNSHADED
	mat.albedo_color = Color.CYAN
	mesh.surface_begin(Mesh.PRIMITIVE_LINE_STRIP, mat)
	for v in vertices:
		mesh.surface_add_vertex(v)
	mesh.surface_end()
	# Assign mesh
	self.mesh = mesh

func _on_exponential_spiral_screen_redraw_spiral(real_part: float, imag_part: float) -> void:
	if !hide_ui:
		_real_part = real_part
		_imag_part = imag_part
		_draw_spiral()
