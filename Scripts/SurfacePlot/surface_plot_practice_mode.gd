extends GameMode

class_name SurfacePlotPracticeMode

@onready var master: Node3D = $".."
@export var task_manager: SurfacePlotTaskManager

func start_game():
	pass

func on_pointer_clicked(_event: Variant) -> void:
	pass

func on_pointer_hovering(_event: Variant) -> void:
	pass

func on_task_button_pressed(_task_type: String) -> void:
	pass
