extends MeshInstance3D

class_name ExponentialSpiralCoords

@export var step_size: float = 1

func _ready() -> void:
	pass

func draw(max_x: float, max_y: float, max_z: float):
	# Calculate the number of steps in x = y, z
	var max_coord_xy := ceili(max(abs(max_x), abs(max_y)))
	var max_coord_z := ceili(abs(max_z))
	var steps_xy :int = 2 * max_coord_xy / step_size + 1
	var steps_z :int = max_coord_z / step_size + 1
	
	# Calculate Vertices for primitive lines
	var vertices :Array[Vector3]
	var z_layer :float = 0
	for i in steps_z:
		for j in steps_xy: # create vertical lines from left to right
			var current_x = max_coord_xy - j * step_size
			vertices.append(Vector3(current_x, max_coord_xy, z_layer)) # top vertices
			vertices.append(Vector3(current_x, -max_coord_xy, z_layer)) #bottom vertices
		for k in steps_xy: # create horizontal lines from top to bottom
			var current_y = max_coord_xy - k * step_size
			vertices.append(Vector3(max_coord_xy, current_y, z_layer)) # left vertices
			vertices.append(Vector3(-max_coord_xy, current_y, z_layer)) # right vertices
		z_layer += step_size
	
	# Create Mesh
	var mesh := ImmediateMesh.new()
	var mat := StandardMaterial3D.new()
	mat.shading_mode = BaseMaterial3D.SHADING_MODE_UNSHADED
	mat.albedo_color = Color.DIM_GRAY
	mesh.surface_begin(Mesh.PRIMITIVE_LINES, mat)
	for v in vertices:
		mesh.surface_add_vertex(v)
	mesh.surface_end()
	self.mesh = mesh
