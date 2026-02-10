extends Node
## The eventbus for all signals emitted by the player or actions related to the player.
##
## All signals concerning the player should be declared and emitted from here. Observers can connect to this bus to listen to signals.

signal pointer_event(event: Variant) ## Emitted when player clicks something with the laserpointer.
signal passive_pointer_event(event: Variant) ## Emitted when player hovers over something with the laserpointer.
signal player_fell ## Emitted when player falls into the safety net below the map
signal left_hand_tilted ## Emitted when player tilts the left hand to display HUD
signal left_hand_neutral ## Emitted when player puts the left hand into neutral position

signal task_button_pressed(task_type: String) ## Emitted when the player presses a task_button.

signal player_entered_name ## Emitted when player entered his name

signal start_complex_countdown ## Emitted once complex countdown is started.

signal hud_req_change_text(hud_text: String) ## Emitted when scene requests hud to change text

signal exponential_spiral_value_changed(real_part: float, imag_part: float) ## Emitted when the value of s for the exponential spiral is changed
