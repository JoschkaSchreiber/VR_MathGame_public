extends Control

class_name ExponentialSpiralUI

@onready var label_real: Label = $MarginContainer/VBoxContainer/LabelReal
@onready var label_imaginary: Label = $MarginContainer/VBoxContainer/LabelImaginary

var real_part: float = 0.0
var imag_part: float = 0.0

func _on_h_slider_imaginary_value_changed(value: float) -> void:
	imag_part = value
	label_imaginary.text = "Imaginärteil: %.1f" %imag_part
	PlayerEventBus.emit_signal("exponential_spiral_value_changed", real_part, imag_part)


func _on_h_slider_real_value_changed(value: float) -> void:
	real_part = value
	label_real.text = "Realteil: %.1f" %real_part
	PlayerEventBus.emit_signal("exponential_spiral_value_changed", real_part, imag_part)
