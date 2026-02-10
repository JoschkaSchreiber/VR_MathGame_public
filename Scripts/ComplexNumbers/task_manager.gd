extends Node
## This class handles tasks in the complex numbers stage.
##
## Each instance will have one array of ComplexNumbersTasks for each category.
## The task manager handles both activating/deactivating tasks, and comparing a suggested solution with the actual solution.
## There should be a task manager instance passed into any gamemode.
class_name TaskManager

var all_tasks: Array[ComplexNumbersTask]
var random_stack: Array[ComplexNumbersTask]

@export var tasks_find: Array[ComplexNumbersTask] ## All Tasks of type: a + i*b
@export var tasks_find_expo: Array[ComplexNumbersTask] ## All tasks of type: r * exp(i*phi)
@export var tasks_add_subtract: Array[ComplexNumbersTask] ## All tasks of type: z_1 +- z_2
@export var tasks_multiply_divide: Array[ComplexNumbersTask] ## All tasks of type: z_1 */ z_2
@export var error_margin: float = 1.25 ## The maximum euclidean distance between a suggested solution and the actual solution allowed, for the suggested solution to still be considered correct.

var index_find: int = 0
var index_find_expo: int = 0
var index_add_subtract: int = 0
var index_multiply_divide: int = 0

var active_task: ComplexNumbersTask
var task_completed: bool

func _ready():
	# Init RNG
	randomize()
	# Get all tasks
	all_tasks = tasks_find.duplicate() + tasks_find_expo.duplicate() + tasks_add_subtract.duplicate() + tasks_multiply_divide.duplicate()
	init_random_stack()

func reset(): ## Resets the task manager instance to its default state.
	active_task = null
	task_completed = false

func set_task(task_type: String): ## Sets the next task in the array of the specified task type as the new active task.
	# Assign new task
	match task_type:
		"find":
			active_task = tasks_find[index_find]
			index_find = (index_find + 1) % tasks_find.size()
		"add_subtract":
			active_task = tasks_add_subtract[index_add_subtract]
			index_add_subtract = (index_add_subtract + 1) % tasks_add_subtract.size()
		"multiply_divide":
			active_task = tasks_multiply_divide[index_multiply_divide]
			index_multiply_divide = (index_multiply_divide + 1) % tasks_multiply_divide.size()
		"find_expo":
			active_task = tasks_find_expo[index_find_expo]
			index_find_expo =(index_find_expo + 1) % tasks_find_expo.size()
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

func get_task_diffculty()->ComplexNumbersTask.DIFFICULTY: ## Returns the taks difficulty of the currently active task.
	return active_task.difficulty

func check_solution(solution: Vector2)->bool: ## Checks the suggested solution against the actual solution of the currently active task.
	task_completed = solution.distance_to(active_task.target_value) <= error_margin
	return task_completed
