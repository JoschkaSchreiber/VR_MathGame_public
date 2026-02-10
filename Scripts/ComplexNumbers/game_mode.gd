extends Node
## Base class to define any gamemode to be used in any stage.
##
## The derived classes can be used in the master class, to define gamemodes.
## Any gamemode needs to implement the methods:
## start_game()
## on_pointer_clicked()
## on_pointer_hovering()
## on_task_button_pressed()
## If the gamemode does not require one of the methods functionality, it should just contain a pass statement.
class_name GameMode

func start_game(): ## To be run once when the gamemode is started.
	push_error("start_game() not implemented")

func on_pointer_clicked(_event: Variant) -> void: ## To be run anytime the player clicks something with the laserpointer.
	push_error("on_pointer_clicked() not implemented")

func on_pointer_hovering(_event: Variant) -> void: ## To be run anytime the player hovers over something with the laserpointer.
	push_error("on_pointer_hovering() not implemented")

func on_task_button_pressed(_task_type: String) -> void: ## To be run anytime the player selects a task from the gui.
	push_error("on_task_button_pressed() not implemented")
