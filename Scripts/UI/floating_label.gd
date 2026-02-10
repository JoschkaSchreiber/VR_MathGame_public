extends Label3D
## Floating label to represent the coordinates the player is looking at.
##
## Coordinates will be displayed as real and imaginary part of a complex number.

func update_text(coords:Vector2): ## Takes the local coordinates of the playboard, and represents the RE and IM parts of the complex number the player is pointing at.
	if coords.y >= 0:
		self.text = "%.1f + j %.1f" % [coords.x, coords.y]
	else:
		self.text = "%.1f - j %.1f" % [coords.x, -coords.y]
