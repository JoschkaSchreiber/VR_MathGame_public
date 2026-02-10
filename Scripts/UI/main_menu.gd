extends Control

func _on_load_scene_surface_plot_pressed() -> void:
	SceneManager.load_scene(SceneManager.SCENES.SURFACE_PLOT)


func _on_load_scene_complex_numbers_vertical_pressed() -> void:
	SceneManager.load_scene(SceneManager.SCENES.COMPLEX_NUMBERS)


func _on_load_scene_tutorial_pressed() -> void:
	SceneManager.load_scene(SceneManager.SCENES.TUTORIAL)


func _on_load_scene_test_stage_pressed() -> void:
	SceneManager.load_scene(SceneManager.SCENES.TEST)
