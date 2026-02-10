extends Node3D


@onready var task_manager: Node = $TaskManager
@onready var hud: Label3D = $HUD
@onready var viewport: XRToolsViewport2DIn3D = $Viewport2Din3D
var gui_scene: Node
var gui_scene_packed: PackedScene
var success_label = preload("res://Scenes/Gamemodes/ComplexNumbers/success_label_3d.tscn")
var player_node: Node

func _ready() -> void:
	# Load and instanstiate the GUIScene to the viewport
	gui_scene_packed = preload("res://Scenes/UI/complex_numbers_menu.tscn")
	viewport.set_scene(gui_scene_packed)
	gui_scene = viewport.get_scene_instance()
	# Connect Signals of GUIScene
	gui_scene.task_button_pressed.connect(_on_task_button_pressed)
	# Get Player Node
	player_node = get_tree().root.get_node("Root/Player")


func _on_task_button_pressed(task_type: String) -> void:
	task_manager.set_task(task_type)
	gui_scene.update_current_task_label(task_manager.get_task_text())
	hud.modulate = Color(1,1,1,1)

# Callback for when player presses LaserPointer
func _on_player_pointer_event(event: Variant) -> void:
	# Make sure target is Ground
	if event.target.name != "Ground":
		return
	# Make sure there is an active task that hasnt been completed
	if !task_manager.active_task or task_manager.task_completed:
		return
	var x_pos = event.position.x
	var z_pos = event.position.z * -1
	var coords = Vector2(x_pos, z_pos)
	hud.update_text(coords)
	hud.position = event.position
	hud.position.y = 2
	
	if task_manager.check_solution(coords):
		_on_correct_solution(event.position)
	else:
		_on_wrong_solution(event.position)
		
#Callback for when player hovers over Obejct with pointer
func _on_player_passive_pointer_event(event: Variant) -> void:
	# Make sure target is Ground
	if event.target.name != "Ground":
		return
	var x_pos = event.position.x
	var z_pos = event.position.z * -1
	var coords = Vector2(x_pos, z_pos)
	hud.update_text(coords)
	hud.position = event.position
	hud.position.y = 2

func _on_correct_solution(event_position: Vector3):
	# Spawn succes_label
	var label = success_label.instantiate()
	label.init(event_position, Color(0, 0.67, 0, 1), "Gut gemacht!")
	get_tree().current_scene.add_child(label)
	# Update GUI
	gui_scene.update_current_task_label("Gut gemacht!")
	hud.modulate = Color(0,1,0)

func _on_wrong_solution(event_position: Vector3):
	# Spawn succes_label
	var label = success_label.instantiate()
	label.init(event_position, Color(0.67, 0, 0, 1), "X")
	get_tree().current_scene.add_child(label)
	
	if player_node:
		player_node.trigger_haptic_feedback()
