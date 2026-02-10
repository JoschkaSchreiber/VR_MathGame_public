extends Node3D
## The mascot, giving helpful information and interacting with the player.
##
## It has animations for talking and idling, and can emit voicelines.
class_name Rufi

@onready var animation_player: AnimationPlayer = $AnimationPlayer
@onready var voice_emitter: AudioStreamPlayer3D = $VoiceEmitter
@onready var mouth: MeshInstance3D = $Mouth
@onready var mouth_talking: MeshInstance3D = $MouthTalking

## The categories for different voicelines.
enum VOICELINE_CATEGORIES{
	## To be used in the tutorial stage.
	TUTORIAL,
	## To be used to greet the player.
	GREETING,
	## To be used to warn the player, when annoyed.
	WARNING,
	## To be used to thank the player.
	THANKS,
	## To be used to comment on the player falling of the map.
	PLAYER_FELL
}

## Dictionary for all voicelines, seperated into categories.
var voicelines = {
	VOICELINE_CATEGORIES.TUTORIAL : [
		preload("res://assets/Sounds/Rufi/tutorial_0.wav"),
		preload("res://assets/Sounds/Rufi/tutorial_1.wav"),
		preload("res://assets/Sounds/Rufi/tutorial_2.wav"),
		preload("res://assets/Sounds/Rufi/tutorial_3.wav"),
		preload("res://assets/Sounds/Rufi/tutorial_4.wav"),
		preload("res://assets/Sounds/Rufi/tutorial_5.wav"),
		preload("res://assets/Sounds/Rufi/tutorial_6.wav")
	],
	VOICELINE_CATEGORIES.GREETING : [
		preload("res://assets/Sounds/Rufi/greeting_1.wav"),
		preload("res://assets/Sounds/Rufi/greeting_2.wav"),
		preload("res://assets/Sounds/Rufi/greeting_3.wav")
	],
	VOICELINE_CATEGORIES.WARNING : [
		preload("res://assets/Sounds/Rufi/warning_1.wav"),
		preload("res://assets/Sounds/Rufi/warning_2.wav"),
		preload("res://assets/Sounds/Rufi/warning_3.wav")
	],
	VOICELINE_CATEGORIES.THANKS : [
		preload("res://assets/Sounds/Rufi/thanks_1.wav")
	],
	VOICELINE_CATEGORIES.PLAYER_FELL: [
		preload("res://assets/Sounds/Rufi/player_fell_1.wav"),
		preload("res://assets/Sounds/Rufi/player_fell_2.wav"),
		preload("res://assets/Sounds/Rufi/player_fell_3.wav"),
		preload("res://assets/Sounds/Rufi/player_fell_4.wav"),
		preload("res://assets/Sounds/Rufi/player_fell_5.wav"),
	]
}

const SPEED_SCALE_TALKING = 0.5 ## Modifies the speed_scale for the talking animation.
var mood: int = 0 ## The mood towards the player, a higher score represents annoyance.
var voiceline_queue: Array[AudioStream] = [] ## The queue for voicelines waiting to be played.

func _ready() -> void:
	animation_player.get_animation("Talking").loop_mode = Animation.LOOP_LINEAR
	animation_player.get_animation("Idle").loop_mode = Animation.LOOP_LINEAR
	animation_player.play("Idle")

func on_clicked(): ## Called from master scene when player clicks on Rufi.
	if mood < 5:
		play_voiceline(VOICELINE_CATEGORIES.GREETING)
	else:
		play_voiceline(VOICELINE_CATEGORIES.WARNING)
	mood += 1

func queue_voiceline(voiceline_type: VOICELINE_CATEGORIES, index: int = -1): ## Puts a voiceline of specified type and index in the queue. If the index is -1, the voiceline will be picked out of the specified category randomly.
	if !voicelines.has(voiceline_type):
		return
	var line
	var lines = voicelines[voiceline_type]
	if index == -1:
		line = lines[randi() % lines.size()]
	else:
		line = lines[index % lines.size()]
	voiceline_queue.append(line)
	_try_to_play_next_voiceline()

# Play voiceline from queue
func _try_to_play_next_voiceline():
	if voice_emitter.playing:
		return
	if voiceline_queue.is_empty():
		return
	var line = voiceline_queue.pop_front()
	_play_voiceline(line)

## Immediately plays a voiceline of specified type and index, interrupting any voiceline currently played. If the index is -1, the voiceline will be picked out of the specified category randomly.
func play_voiceline(voiceline_type: VOICELINE_CATEGORIES, index: int = -1): 
	if !voicelines.has(voiceline_type):
		return
	var line
	var lines = voicelines[voiceline_type]
	if index == -1:
		line = lines[randi() % lines.size()]
	else:
		line = lines[index % lines.size()]
	_play_voiceline(line)

# Starts talking
func _play_voiceline(line: Resource):
	voice_emitter.stream = line
	voice_emitter.play()
	mouth.hide()
	mouth_talking.show()
	animation_player.speed_scale = SPEED_SCALE_TALKING
	animation_player.play("Talking")

# Stops talking
func _on_voice_emitter_finished() -> void:
	mouth_talking.hide()
	mouth.show()
	animation_player.stop()
	animation_player.speed_scale = 1.0
	animation_player.play("Idle")
	_try_to_play_next_voiceline()
	
