extends XROrigin3D

signal left_hand_tilted

@onready var right_controller: XRController3D = $RightController
@onready var left_hand: XRToolsHand = $LeftController/LeftHand

var trigger_released = true

func _ready():
	pass

func _process(_delta: float) -> void:
	var z_rotation = left_hand.global_rotation_degrees.z
	# Hand in tilted position
	if z_rotation < -35 and z_rotation > -115:
		PlayerEventBus.left_hand_tilted.emit()
	else:
		PlayerEventBus.left_hand_neutral.emit()

func trigger_haptic_feedback():
	var xr_interface = XRServer.primary_interface
	if xr_interface and xr_interface is OpenXRInterface:
		xr_interface.trigger_haptic_pulse("haptic", "/user/hand/right", 0.0, 1.0, 0.2, 0.0)
	
func _on_function_pointer_pointing_event(event: Variant) -> void:
	# Fire this when player clicks something
	if right_controller.is_button_pressed("trigger_click") and trigger_released:
		PlayerEventBus.emit_signal("pointer_event", event)
		trigger_released = false
	# Fire this when laser is just hovering
	else:
		PlayerEventBus.emit_signal("passive_pointer_event", event)


func _on_right_controller_button_released(name: String) -> void:
	if name == "trigger_click":
		trigger_released = true


func _on_right_controller_button_pressed(name: String) -> void:
	if name == "by_button":
		SceneManager.load_scene(SceneManager.SCENES.MAIN_MENU)
