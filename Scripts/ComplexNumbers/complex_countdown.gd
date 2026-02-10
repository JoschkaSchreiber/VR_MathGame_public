extends GameMode
## Implementation of a gamemode, where the player has to solve as many tasks as possible in a set amount of time.
##
## The player gets 60 seconds to start with. As soon as the start button is pressed, the player will get a task to solve and the clock starts to run.
## If the player finds the correct solution, he will get 1 point, and an extra 2 seconds.
## If the player chooses an incorrect solution, he will get a 5 second time penalty.
## Afterwards he gets a new task automatically.


class_name ComplexCountdown

@onready var master: Node3D = $".."	## This node is the master node, in which this gamemode is run.

signal game_over	## Signals that the game is over

@export var task_manager: TaskManager	## The task_manager instance for this gamemode

@export_group("Settings")
@export var time_start := 60.0	## The amount of time the player starts with
@export var time_increment_base := 1.0	## The amount of time the player is awarded on a correct solution
@export var time_decrement_base := 5.0	## The amount of time the player is penalized for on an incorrect solution

var score
var time_left := 0.0
var is_running := false

func start_game(): ## To be called to start the game.
	score = 0
	time_left = time_start
	is_running = true
	task_manager.set_random_task()
	master.set_gui_text(task_manager.get_task_text())
	master.set_clock(true)
	master.play_start_sound()

func _create_gui_text()->String:
	return "%.1f" %get_time_remaining() + "\n" + task_manager.get_task_text() + "\n" + _get_difficulty_display(task_manager.get_task_diffculty())

func _get_difficulty_display(difficulty: ComplexNumbersTask.DIFFICULTY)->String:
	var return_text: String
	match difficulty:
		ComplexNumbersTask.DIFFICULTY.VERY_EASY:
			return_text = "sehr einfach"
		ComplexNumbersTask.DIFFICULTY.EASY:
			return_text = "einfach"
		ComplexNumbersTask.DIFFICULTY.MEDIUM:
			return_text = "mittelschwer"
		ComplexNumbersTask.DIFFICULTY.HARD:
			return_text = "schwer"
		ComplexNumbersTask.DIFFICULTY.VERY_HARD:
			return_text = "sehr schwer"
	return return_text

func _get_difficulty_modifier(difficulty: ComplexNumbersTask.DIFFICULTY)->float:
	var modifier: float
	match difficulty:
		ComplexNumbersTask.DIFFICULTY.VERY_EASY:
			modifier = 0
		ComplexNumbersTask.DIFFICULTY.EASY:
			modifier = 1
		ComplexNumbersTask.DIFFICULTY.MEDIUM:
			modifier = 2
		ComplexNumbersTask.DIFFICULTY.HARD:
			modifier = 3
		ComplexNumbersTask.DIFFICULTY.VERY_HARD:
			modifier = 4
	return modifier

func increment_time():	## Increments the time by time_increment.
	var time_increment = time_increment_base + _get_difficulty_modifier(task_manager.get_task_diffculty())
	time_left += time_increment

func decrement_time():	## Decrements the time by time_decrement.
	var time_decrement = time_decrement_base - _get_difficulty_modifier(task_manager.get_task_diffculty())
	time_left -= time_decrement

func get_time_remaining() -> float:	## Returns the amount of time remaining.
	return time_left

func _process(delta: float) -> void:
	if !is_running:
		return
	time_left -= delta
	master.set_gui_text(_create_gui_text())
	if time_left <= 0.0:
		end_game()

func end_game():
	is_running = false
	task_manager.reset()
	time_left = 0.0
	master.set_clock(false)
	master.play_game_over_sound()
	master.set_gui_text("Score: %.1f" %score)
	FileManager.save_score("complex_countdown", UserData.user_name, score)
	game_over.emit()


func on_pointer_clicked(event: Variant) -> void:
	if !is_running:
		return
	if event.target.name != "PlayingBoard":
		return
	if !task_manager.active_task:
		return
	var solution_coords = master.get_playboard_coords(event.position)
	var solution_correct = task_manager.check_solution(solution_coords)
	if solution_correct:
		master.spawn_success_indicator(Color(0, 0.67, 0), "Gut gemacht!", event.position)
		master.play_correct_solution_sound()
		score += 1
		increment_time()
		task_manager.set_random_task()
		master.set_gui_text(_create_gui_text())
	else:
		master.spawn_success_indicator(Color(0.67, 0, 0), "X", event.position)
		master.trigger_haptic_feedback()
		decrement_time()
		task_manager.set_random_task()
		master.set_gui_text(_create_gui_text())


func on_pointer_hovering(event: Variant) -> void:
	if !is_running:
		return
	if event.target.name != "PlayingBoard":
		return
	#Update the floating label
	master.update_hovering_label(event)


func on_task_button_pressed(_task_type: String) -> void:
	pass
