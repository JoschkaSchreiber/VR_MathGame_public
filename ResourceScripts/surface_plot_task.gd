extends Resource
## Represents a task for the surface plot scene, with a function expression, and multiple solutions.
class_name SurfacePlotTask

@export var function_expression: String = "x + y"	## The expression of the function to be plotted.
@export var solutions: Array[SurfacePlotSolution]	## First entry needs to be the function expression, second needs to be the unique index from [0,3]
@export var correct_solution_index: int	## The index of the correct solution
