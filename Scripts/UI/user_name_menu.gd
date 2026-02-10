extends Control

@onready var label_ask_for_name: Label = $VBoxContainer/LabelAskForName

func _ready() -> void:
	if UserData.user_name == "":
		pass
	else:
		label_ask_for_name.text = UserData.user_name

func _on_line_edit_user_name_text_submitted(new_text: String) -> void:
	UserData.user_name = new_text
	label_ask_for_name.text = "Viel Spaß, " + UserData.user_name + "!"
	PlayerEventBus.emit_signal("player_entered_name")
