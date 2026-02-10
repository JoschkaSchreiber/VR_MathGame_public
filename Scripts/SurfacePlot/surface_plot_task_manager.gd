extends Node

class_name SurfacePlotTaskManager

var all_tasks: Array[SurfacePlotTask]
var random_stack: Array[SurfacePlotTask]

@export var tasks_fourier: Array[SurfacePlotTask]

var index_fourier: int

var active_task: SurfacePlotTask
var task_completed: bool

func _ready() -> void:
	randomize()
	all_tasks = tasks_fourier.duplicate()
	init_random_stack()
	
func reset():					## Resets the task manager instance to its default state.
	active_task = null
	task_completed = false

func set_task(task_type: String): ## Sets the next task in the array of the specified task type as the new active task.
	# Assign new task
	match task_type:
		"fourier":
			active_task = tasks_fourier[index_fourier]
			index_fourier = (index_fourier + 1) % tasks_fourier.size()
		_:
			active_task = null
	# Set flag to false
	task_completed = false

func set_random_task(): ## Sets a random task of any task type as the new active task. This method will only repeat tasks, once every task has been selected already.
	active_task = random_stack.pop_back()
	if !active_task:
		init_random_stack()
		set_random_task()
	# Set flag to false
	task_completed = false

func init_random_stack(): ## Initializes the random stack of tasks.
	random_stack = all_tasks
	random_stack.shuffle()

func get_task_text()->String: ## Returns the task description of the currently active task.
	return active_task.task_description

func check_solution(solution_index: int)->bool: ## Checks the suggested solution against the actual solution of the currently active task.
	task_completed = solution_index == active_task.correct_solution_index
	return task_completed
