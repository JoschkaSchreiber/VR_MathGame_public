extends MeshInstance3D

class_name SurfacePlot

@export var grid_size: int = 400
@export var spacing: float = 0.125

const Z_MAX = 50
const Z_MIN = -50

var parsed_function = Expression.new()

# Shared arrays
var vertices := []
var normals := []
var uvs := []
var colors := []

var min_z = INF
var max_z = -INF

func _ready():
	await get_tree().process_frame
	_generate_surface_mesh_threaded()

func update_function(expression: String, inputs: PackedStringArray) -> Error:
	var error_code = parsed_function.parse(expression, inputs)
	return error_code

func f(x: float, y: float) -> float:
	var result: float = parsed_function.execute([x, y])
	if result == INF:
		result = Z_MAX
	elif result == -INF:
		result = Z_MIN
	return result

func _generate_surface_mesh_threaded():
	# Compute the minimum and maximum values sequentially
	min_z = INF
	max_z = -INF
	for y in range(grid_size):
		for x in range(grid_size):
			var world_x = (x - grid_size / 2.0) * spacing
			var world_y = (y - grid_size / 2.0) * spacing
			var z = f(world_x, world_y)
			min_z = min(min_z, z)
			max_z = max(max_z, z)

	# Reset arrays
	vertices.clear()
	normals.clear()
	uvs.clear()
	colors.clear()
	vertices.resize(grid_size * grid_size)
	normals.resize(grid_size * grid_size)
	uvs.resize(grid_size * grid_size)
	colors.resize(grid_size * grid_size)

	# Launch group tasks, one task per row
	var group_id = WorkerThreadPool.add_group_task(Callable(self, "_thread_generate_row"), grid_size)
	# Synchronisation barrrier
	WorkerThreadPool.wait_for_group_task_completion(group_id)

	# Assemble mesh on main thread
	call_deferred("_assemble_mesh")

func _thread_generate_row(y: int):
	var height_span = max_z - min_z
	for x in range(grid_size):
		var world_x = (x - grid_size / 2.0) * spacing
		var world_y = (y - grid_size / 2.0) * spacing
		var z = f(world_x, world_y)

		var normalized_z: float
		if height_span != 0.0:
			normalized_z = (z - min_z) / height_span
		else:
			normalized_z = 0.0

		var idx = x + y * grid_size
		var v = Vector3(world_x, z, world_y)
		var uv = Vector2(normalized_z, 0)
		var c = get_heatmap_color(normalized_z)

		vertices[idx] = v
		normals[idx] = Vector3.ZERO
		uvs[idx] = uv
		colors[idx] = c

func _assemble_mesh():
	var indices = PackedInt32Array()
	var packed_vertices = PackedVector3Array(vertices)
	var packed_normals = PackedVector3Array(normals)
	var packed_uvs = PackedVector2Array(uvs)
	var packed_colors = PackedColorArray(colors)

	# Generate indices and normals
	for y in range(grid_size - 1):
		for x in range(grid_size - 1):
			var i = x + y * grid_size
			var i_right = i + 1
			var i_down = i + grid_size
			var i_diag = i_down + 1

			indices.append(i)
			indices.append(i_down)
			indices.append(i_right)
			_add_normal(i, i_down, i_right, packed_vertices, packed_normals)

			indices.append(i_right)
			indices.append(i_down)
			indices.append(i_diag)
			_add_normal(i_right, i_down, i_diag, packed_vertices, packed_normals)

	for i in range(packed_normals.size()):
		packed_normals[i] = packed_normals[i].normalized()

	var arrays = []
	arrays.resize(Mesh.ARRAY_MAX)
	arrays[Mesh.ARRAY_VERTEX] = packed_vertices
	arrays[Mesh.ARRAY_NORMAL] = packed_normals
	arrays[Mesh.ARRAY_TEX_UV] = packed_uvs
	arrays[Mesh.ARRAY_INDEX] = indices
	arrays[Mesh.ARRAY_COLOR] = packed_colors

	var newMesh = ArrayMesh.new()
	newMesh.add_surface_from_arrays(Mesh.PRIMITIVE_TRIANGLES, arrays)

	var mat = StandardMaterial3D.new()
	mat.vertex_color_use_as_albedo = true
	mat.cull_mode = BaseMaterial3D.CULL_DISABLED
	newMesh.surface_set_material(0, mat)

	self.mesh = newMesh

func _add_normal(i1: int, i2: int, i3: int, verts: PackedVector3Array, norms: PackedVector3Array):
	var v1 = verts[i1]
	var v2 = verts[i2]
	var v3 = verts[i3]

	var edge1 = v2 - v1
	var edge2 = v3 - v1
	var normal = edge2.cross(edge1).normalized()

	norms[i1] += normal
	norms[i2] += normal
	norms[i3] += normal

func get_heatmap_color(z: float) -> Color:
	z = clamp(z, 0.0, 1.0)
	if z < 0.33:
		var local_z = z / 0.33
		return Color(0, local_z, 1 - local_z)
	elif z < 0.66:
		var local_z = (z - 0.33) / 0.33
		return Color(local_z, 1.0, 0.0)
	else:
		var local_z = (z - 0.66) / 0.34
		return Color(1.0, 1.0 - local_z, 0.0)
