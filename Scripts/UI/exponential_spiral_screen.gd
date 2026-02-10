extends Node3D

class_name ExponentialSpiralScreen

signal redraw_spiral(real_part: float, imag_part: float)

func _ready() -> void:
	PlayerEventBus.connect("exponential_spiral_value_changed", _on_exponential_spiral_value_changed)

func _on_exponential_spiral_value_changed(real_part: float, imag_part: float):
	redraw_spiral.emit(real_part, imag_part)
