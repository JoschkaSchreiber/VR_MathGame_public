extends Node3D
## The tutorial stage.
##
## The mascot Rufi will explain the basic controls to the player, who will use all the controls to navigate through a simple parcour.
@onready var rufi_1: Rufi = $Rufi1
@onready var rufi_2: Rufi = $Rufi2
@onready var rufi_3: Rufi = $Rufi3
@onready var rufi_4: Rufi = $Rufi4
@onready var area_3d_first_corridor: Area3D = $Area3DFirstCorridor
@onready var area_3d_teleport_area: Area3D = $Area3DTeleportArea
@onready var area_3d_finish_area: Area3D = $Area3DFinishArea

var player_node

func _ready() -> void:
	# Get Player Node
	player_node = get_tree().root.get_node("Root/Player")
	#Connect Signals
	PlayerEventBus.connect("pointer_event", _on_player_pointer_event)
	PlayerEventBus.connect("player_fell", _on_player_fell_off_map)
	# Change the HUD-Text
	PlayerEventBus.emit_signal("hud_req_change_text", "")
	# Play the first voicelines
	rufi_1.queue_voiceline(Rufi.VOICELINE_CATEGORIES.TUTORIAL, 0)
	rufi_1.queue_voiceline(Rufi.VOICELINE_CATEGORIES.TUTORIAL, 1)
	rufi_1.queue_voiceline(Rufi.VOICELINE_CATEGORIES.TUTORIAL, 2)
	rufi_1.queue_voiceline(Rufi.VOICELINE_CATEGORIES.TUTORIAL, 3)
	# Change the HUD-Text
	PlayerEventBus.emit_signal("hud_req_change_text", "Laufe durch den Gang.")

func _on_player_fell_off_map() -> void:
	player_node.global_position = Vector3.ZERO
	rufi_1.play_voiceline(Rufi.VOICELINE_CATEGORIES.PLAYER_FELL)

func _on_player_pointer_event(event: Variant):
	var target = event.target
	if target.name == "Rufi":
		var rufi_instance = target.get_parent()
		if rufi_instance.has_method("on_clicked"):
			rufi_instance.on_clicked()


func _on_area_3d_first_corridor_body_entered(body: Node3D) -> void:
	if body is XRToolsPlayerBody:
		rufi_2.queue_voiceline(Rufi.VOICELINE_CATEGORIES.TUTORIAL, 4)
		area_3d_first_corridor.set_deferred("monitoring",false)
		# Change the HUD-Text
		PlayerEventBus.emit_signal("hud_req_change_text", "Drehe dich nach links, und laufe weiter.")

func _on_area_3d_teleport_area_body_entered(body: Node3D) -> void:
	if body is XRToolsPlayerBody:
		rufi_3.queue_voiceline(Rufi.VOICELINE_CATEGORIES.TUTORIAL, 5)
		area_3d_teleport_area.set_deferred("monitoring",false)
		# Change the HUD-Text
		PlayerEventBus.emit_signal("hud_req_change_text", "Teleportiere dich mit dem linken Trigger über den Abgrund.")

func _on_area_3d_finish_area_body_entered(body: Node3D) -> void:
	if body is XRToolsPlayerBody:
		rufi_4.queue_voiceline(Rufi.VOICELINE_CATEGORIES.TUTORIAL, 6)
		area_3d_finish_area.set_deferred("monitoring",false)
		# Change the HUD-Text
		PlayerEventBus.emit_signal("hud_req_change_text", "Beende das Tutorial, indem du die Schaltfläche mit dem rechten Trigger anklickst.")
