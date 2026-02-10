extends Node3D

@export var screen_dimensions: Vector2

@onready var background_mesh: MeshInstance3D = $BackgroundMesh
@onready var label_3d: Label3D = $Label3D

func _ready() -> void:
	PlayerEventBus.connect("left_hand_tilted", display_hud)
	PlayerEventBus.connect("left_hand_neutral", hide_hud)
	PlayerEventBus.connect("hud_req_change_text", change_text)
	_calibrate_screen()

func _calibrate_screen():
	background_mesh.mesh.size = screen_dimensions
	label_3d.width = screen_dimensions.x / label_3d.pixel_size


func display_hud():
	self.show()

func hide_hud():
	self.hide()

func change_text(hud_text: String):
	label_3d.text = hud_text
