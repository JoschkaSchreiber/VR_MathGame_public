extends Node3D

@onready var surface_plot: SurfacePlot = $SurfacePlot
@onready var task_manager: SurfacePlotTaskManager = $SurfacePlotTaskManager

func _ready() -> void:
	# DEBUG
	task_manager.set_random_task()
	var inputs = PackedStringArray(["x", "y"])
	var expression = task_manager.active_task.function_expression
	surface_plot.update_function(expression, inputs)
