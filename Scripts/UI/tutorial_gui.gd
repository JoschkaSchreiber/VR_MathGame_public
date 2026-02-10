extends Control


func _on_button_finish_tutorial_pressed() -> void:
	SceneManager.load_scene(SceneManager.SCENES.MAIN_MENU)
