extends Node3D
## The main stage, acting as a central hub.
##
## Features a GUI for selecting a username, a GUI for selecting a new stage and a Rufi instance.
@onready var rufi: Rufi = $Rufi

var player_node: Node

func _ready() -> void:
	# Get Player Node
	player_node = get_tree().root.get_node("Root/Player")
	# Connect Signals
	PlayerEventBus.connect("pointer_event", _on_player_pointer_event)
	PlayerEventBus.connect("player_entered_name", _on_player_entered_name)
	# Change the HUD-Text
	PlayerEventBus.emit_signal("hud_req_change_text", "Das ist das Hauptmenü. Hier kannst du deinen Namen eingeben, und andere Stages besuchen.")

func _on_safety_net_body_entered(body: Node3D) -> void:
	if body is XRToolsPlayerBody:
		player_node.global_position = Vector3.ZERO
		rufi.play_voiceline(Rufi.VOICELINE_CATEGORIES.PLAYER_FELL)

func _on_player_pointer_event(event: Variant):
	var target = event.target
	if target.name == "Rufi":
		var rufi_instance = target.get_parent()
		if rufi_instance.has_method("on_clicked"):
			rufi_instance.on_clicked()

func _on_player_entered_name():
	rufi.play_voiceline(Rufi.VOICELINE_CATEGORIES.THANKS)
	
