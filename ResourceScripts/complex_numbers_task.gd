extends Resource
## Base class for any task to be used in the complex numbers scene. 
##
## Each task instance specifies:
## -a task description, which will be visible to the player
## -a target value, representing the correct solution
## -a task type
## -a diffculty level

class_name ComplexNumbersTask

## All possible task types
enum TASK_TYPE
{
	## Find a complex number in rectangular form: RE + i*IM
	FIND,
	## Find a complex number in exponential form: r * exp(phi*i)
	FIND_EXPO,
	## Find a complex number that is the result of an addition/subtraction
	ADD_SUBTRACT,
	## Find a complex number that is the result of a multiplication/division
	MULTIPLY_DIVIDE
}
## All possible difficulty levels
enum DIFFICULTY
{
	VERY_EASY,
	EASY,
	MEDIUM,
	HARD,
	VERY_HARD
}
## The textual description of the task, which will be visible to the player
@export var task_description: String
## The correct solution for the task, stored in a Vector2.
## x => real part
## y => imaginary part
@export var target_value: Vector2
## The type of task
@export var task_type: TASK_TYPE
## The diffculty level
@export var difficulty: DIFFICULTY
