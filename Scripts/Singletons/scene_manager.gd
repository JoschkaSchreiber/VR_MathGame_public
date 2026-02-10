extends Node
## Manages loading of all stages.
##
## Any scene that is a stage needs to be added to the SCENES enum, preloaded into a PackedScene and implemented in the load_scene() method.
var test_scene:PackedScene
var tutorial_scene:PackedScene
var main_menu_scene:PackedScene
var surface_plot_scene:PackedScene
var complex_numbers_vertical_scene:PackedScene

var scene_container: Node

## All stage scenes.
enum SCENES{
	## Test scene
	TEST,
	## Tutorial scene
	TUTORIAL,
	## Main menu scene
	MAIN_MENU,
	## Complex numbers scene
	COMPLEX_NUMBERS,
	## Surface plot scene
	SURFACE_PLOT
}

func _ready() -> void:
	scene_container = get_tree().root.get_node("Root").get_node("SceneContainer")
	test_scene = preload("res://Scenes/TestArea/test_area.tscn")
	tutorial_scene = preload("res://Scenes/Tutorial/tutorial_area.tscn")
	main_menu_scene = preload("res://Scenes/MainMenu/main_menu.tscn")
	surface_plot_scene = preload("res://Scenes/Gamemodes/SurfacePlot/surface_plot_scene.tscn")
	complex_numbers_vertical_scene = preload("res://Scenes/Gamemodes/ComplexNumbers/complex_numbers_vertical.tscn")
	_load_scene(tutorial_scene)

func load_scene(scene: SCENES)->bool: ## Loads the specified scene as the new stage.
	match scene:
		SCENES.TEST:
			_load_scene(test_scene)
			return true
		SCENES.TUTORIAL:
			_load_scene(tutorial_scene)
			return true
		SCENES.MAIN_MENU:
			_load_scene(main_menu_scene)
			return true
		SCENES.SURFACE_PLOT:
			_load_scene(surface_plot_scene)
			return true
		SCENES.COMPLEX_NUMBERS:
			_load_scene(complex_numbers_vertical_scene)
			return true
		_:
			return false

func _load_scene(scene:PackedScene):
	if scene and scene_container:
		# Delete the HUD-Text
		PlayerEventBus.emit_signal("hud_req_change_text", "")
		# Remove existing children from container
		for child in scene_container.get_children():
			child.queue_free()
		# Add new scene to container
		var new_scene = scene.instantiate()
		scene_container.add_child(new_scene)
		# Reposition player to the center of the world
		var player = get_tree().root.get_node("Root/Player")
		player.global_position = Vector3.ZERO
