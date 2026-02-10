@tool
extends StaticBody3D
## A Generic Box Mesh with collision. 
## 
## Can be used as ground, walls or floors that the player collides with.
class_name StaticBox

var mesh_instance: MeshInstance3D
var collision_shape: CollisionShape3D

@export var size: Vector3 = Vector3(10, 1, 10) : set = _set_size
@export var material: Material : set = _set_material

func _notification(what):
	if what == NOTIFICATION_ENTER_TREE:
		mesh_instance = get_node_or_null("MeshInstance3D")
		collision_shape = get_node_or_null("CollisionShape3D")
		_update()

func _set_size(value: Vector3) -> void:
	size = value
	_update()

func _set_material(value: Material) -> void:
	material = value
	_update()

func _update() -> void:
	if not mesh_instance or not collision_shape:
		return # safety check

	# Update mesh
	var mesh = BoxMesh.new()
	mesh.size = size
	mesh_instance.mesh = mesh
	mesh_instance.material_override = material if material else null

	# Update collision
	var shape = BoxShape3D.new()
	shape.size = size
	collision_shape.shape = shape
