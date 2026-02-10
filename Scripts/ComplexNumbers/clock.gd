extends Label3D

@onready var clock_sound: AudioStreamPlayer3D = $ClockSound

var _is_running: bool = false

func stop():
	_is_running = false
	clock_sound.stop()

func start():
	_is_running = true
	clock_sound.play()

func try_to_play_clock_sound():
	if _is_running:
		clock_sound.play()
	
func _on_clock_sound_finished() -> void:
	try_to_play_clock_sound()
