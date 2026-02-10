extends GameMode
## The default mode for the complex numbers stage.
##
## The player can select a task category, and will get a corresponding task.
## There is feedback for correct/incorrect solutions, but no scoring.
class_name PracticeMode

@onready var master: Node3D = $".."
@export var task_manager: TaskManager

func start_game():
	pass

func on_pointer_clicked(event: Variant) -> void:
	if event.target.name != "PlayingBoard":
		return
	if !task_manager.active_task or task_manager.task_completed:
		return
	var solution_coords = master.get_playboard_coords(event.position)
	var solution_correct = task_manager.check_solution(solution_coords)
	if solution_correct:
		master.spawn_success_indicator(Color(0, 0.67, 0), "Gut gemacht!", event.position)
		master.play_correct_solution_sound()
		master.set_gui_text("Gut gemacht!")
	else:
		master.spawn_success_indicator(Color(0.67, 0, 0), "X", event.position)
		master.trigger_haptic_feedback()


func on_pointer_hovering(event: Variant) -> void:
	if event.target.name != "PlayingBoard":
		return
	# Update the floating label
	master.update_hovering_label(event)


func on_task_button_pressed(task_type: String) -> void:
	task_manager.set_task(task_type)
	master.set_gui_text(task_manager.get_task_text())
