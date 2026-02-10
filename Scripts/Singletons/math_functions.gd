extends Node
## Singleton for mathematical functions that are not part of the engine.

## Returns the value for a given t of a rectangle function. 
func rect(t :float, period :float = 2.0, amp :float = 1.0, pulse_width: float = 1.0, t_offset :float = -0.5, y_offset :float = 0.0) -> float:
	# Shift t
	var t_shift = t + t_offset
	# Determine if t is within high half-period
	if wrapf(t_shift, 0.0, period) < pulse_width:
		return amp + y_offset
	else:
		return y_offset
