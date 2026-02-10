extends Node3D
## Stage Scene for complex numbers.
##
## This scene acts as the stage for all complex numbers games.
## It features a playing board that represents the complex plane, a GUI for selecting gamemodes and relaying information, and a Rufi-instance.

class_name ComplexNumbersVertical

@onready var game_over_sound: AudioStreamPlayer = $GameOverSound 
@onready var start_sound: AudioStreamPlayer = $StartSound
@onready var correct_solution_sound: AudioStreamPlayer = $CorrectSolutionSound
@onready var clock: Label3D = $Clock
@onready var rufi: Rufi = $Rufi
@onready var task_manager: TaskManager = $TaskManager
@onready var viewport: XRToolsViewport2DIn3D = $Viewport2Din3D
@onready var floating_label: Label3D = $FloatingLabel
@onready var complex_countdown: ComplexCountdown = $ComplexCountdown
@onready var practice_mode: PracticeMode = $PracticeMode


var active_mode: GameMode ## The gamemode that is currently active.
var success_label = preload("res://Scenes/Gamemodes/ComplexNumbers/success_label_3d.tscn")
var y_offset: float = 10 ## The offset of the playing board from the ground.
var z_offset: float = 2 ## The offset of the succes indicator from the playing board.
var gui_scene: Node
var gui_scene_packed: PackedScene
var player_node: Node

func _ready() -> void:
	# Load and instanstiate the GUIScene to the viewport
	gui_scene_packed = preload("res://Scenes/UI/complex_numbers_menu.tscn")
	viewport.set_scene(gui_scene_packed)
	gui_scene = viewport.get_scene_instance()
	# Connect Signals
	PlayerEventBus.connect("pointer_event", _on_player_pointer_event)
	PlayerEventBus.connect("passive_pointer_event", _on_player_passive_pointer_event)
	PlayerEventBus.connect("task_button_pressed", _on_task_button_pressed)
	PlayerEventBus.connect("start_complex_countdown", _on_start_complex_countdown)
	PlayerEventBus.connect("player_fell", _on_player_fell_off_map)
	# Get Player Node
	player_node = get_tree().root.get_node("Root/Player")
	# Change the HUD-Text
	PlayerEventBus.emit_signal("hud_req_change_text", "Hier kannst du komplexe Zahlen üben.")
	# Set Gamemode to Practice
	active_mode = practice_mode

# Callback for player pointing and clicking
func _on_player_pointer_event(event: Variant):
	active_mode.on_pointer_clicked(event)
	var target = event.target
	if target.name == "Rufi":
		var rufi_instance = target.get_parent()
		if rufi_instance.has_method("on_clicked"):
			rufi_instance.on_clicked()

# Callback for player hovering with Pointer
func _on_player_passive_pointer_event(event: Variant):
	active_mode.on_pointer_hovering(event)

# Callback for a task button being pressed
func _on_task_button_pressed(task_type: String):
	active_mode.on_task_button_pressed(task_type)

func get_playboard_coords(event_position: Vector3) -> Vector2: ## Takes the coordinates of any event, and maps them to the local coordinates of the playing board.
	var x_pos = event_position.x
	var y_pos = event_position.y - y_offset
	return Vector2(x_pos, y_pos)

func set_gui_text(text: String): ## Sets the task description of the GUI.
	gui_scene.update_current_task_label(text)
	# Change the HUD-Text
	PlayerEventBus.emit_signal("hud_req_change_text", text)

func update_hovering_label(pointer_event: Variant): ## Updates the label showing the coordinates of the laser pointer.
	var complex_coords = get_playboard_coords(pointer_event.position)
	floating_label.update_text(complex_coords)
	var pos = Vector3(pointer_event.position)
	pos.z += z_offset
	floating_label.global_position = pos

func spawn_success_indicator(color: Color, text: String, spawn_position: Vector3): ## Spawns a success indicator at the given position.
	var label = success_label.instantiate()
	spawn_position.z += z_offset
	label.init(spawn_position, color, text)
	get_tree().current_scene.add_child(label)

func set_clock(running: bool): ## Sets the clock.
	if running:
		clock.start()
	else:
		clock.stop()

func trigger_haptic_feedback(): ## Triggers haptic feedback on the right controller.
	player_node.trigger_haptic_feedback()

func play_correct_solution_sound(): ## Plays the sound for a correct solution.
	correct_solution_sound.play()

func play_start_sound(): ## Plays the sound for game starting.
	start_sound.play()

func play_game_over_sound(): ## Plays the sound for game over.
	game_over_sound.play()

# Callback for UI-Button starting complex_countdown
func _on_start_complex_countdown():
	active_mode = complex_countdown
	gui_scene.block_menu_buttons()
	gui_scene.update_current_task_label("")
	gui_scene.hide_leaderboard()
	active_mode.start_game()

func _on_complex_countdown_game_over():
	gui_scene.unblock_menu_buttons()
	active_mode = practice_mode
	gui_scene.update_leaderboard("complex_countdown", "Complex Countdown")

# Handles player falling of the map
func _on_player_fell_off_map() -> void:
	player_node.global_position = Vector3.ZERO
	rufi.play_voiceline(Rufi.VOICELINE_CATEGORIES.PLAYER_FELL)
