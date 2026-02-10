extends Control

@onready var label_current_task: Label = $MarginContainer/VBoxContainer1/LabelCurrentTask
@onready var v_box_container_gamemodes: VBoxContainer = $MarginContainer2/VBoxContainer/VBoxContainerGamemodes
@onready var v_box_container_complex_countdown: VBoxContainer = $MarginContainer2/VBoxContainer/VBoxContainerComplexCountdown
@onready var v_box_container_practice_modes: VBoxContainer = $MarginContainer2/VBoxContainer/VBoxContainerPracticeModes
@onready var button_load_main_menu: Button = $MarginContainer/VBoxContainer1/ButtonLoadMainMenu
@onready var button_back: Button = $MarginContainer2/VBoxContainer/ButtonBack
@onready var button_start_complex_countdown: Button = $MarginContainer2/VBoxContainer/VBoxContainerComplexCountdown/ButtonStartComplexCountdown
@onready var leaderboard: Control = $MarginContainer/VBoxContainer1/Leaderboard


func hide_leaderboard(): ## Hides the leaderboard.
	leaderboard.text = ""

func update_leaderboard(gamemode: String, displayname: String): ## Loads the leaderboard text of specified gamemode.
	leaderboard.text = displayname + "\n" + FileManager.get_leaderboard_as_text(gamemode, 5)

func block_menu_buttons(): ## Blocks all menu buttons.
	button_back.disabled = true
	button_load_main_menu.disabled = true
	button_start_complex_countdown.disabled = true
	
func unblock_menu_buttons(): ## Unblocks all menu buttons.
	button_back.disabled = false
	button_load_main_menu.disabled = false
	button_start_complex_countdown.disabled = false

func _on_button_task_multiply_divide_pressed() -> void:
	PlayerEventBus.emit_signal("task_button_pressed", "multiply_divide")


func _on_button_task_add_subtract_pressed() -> void:
	PlayerEventBus.emit_signal("task_button_pressed", "add_subtract")


func _on_button_task_find_pressed() -> void:
	PlayerEventBus.emit_signal("task_button_pressed", "find")


func _on_button_load_main_menu_pressed() -> void:
	SceneManager.load_scene(SceneManager.SCENES.MAIN_MENU)

func update_current_task_label(task_text: String): ## Sets the task description to task_text.
	label_current_task.text = task_text


func _on_button_task_find_expo_pressed() -> void:
	PlayerEventBus.emit_signal("task_button_pressed", "find_expo")


func _on_button_complex_countdown_pressed() -> void:
	v_box_container_complex_countdown.visible = true
	v_box_container_gamemodes.visible = false
	v_box_container_practice_modes.visible = false
	


func _on_button_practice_mode_pressed() -> void:
	v_box_container_complex_countdown.visible = false
	v_box_container_gamemodes.visible = false
	v_box_container_practice_modes.visible = true


func _on_button_start_complex_countdown_pressed() -> void:
	PlayerEventBus.emit_signal("start_complex_countdown")


func _on_button_back_pressed() -> void:
	v_box_container_complex_countdown.visible = false
	v_box_container_gamemodes.visible = true
	v_box_container_practice_modes.visible = false
	hide_leaderboard()
