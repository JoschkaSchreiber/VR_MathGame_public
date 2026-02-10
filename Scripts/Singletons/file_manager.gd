extends Node
## Handles management of save files.
##
## Any savefile is stored/loaded in JSON format. The name of the file represents the gamemode.
## The data structure is as follows:
## "name" : username, "score" : score

const SAVE_DIR := "user://scores/" ## The directory path to the save files.

func _get_save_path(game_mode: String) -> String:
	return "%s%s.json" % [SAVE_DIR, game_mode]

## Saves the score of the specified gamemode
func save_score(game_mode: String, username: String, score: int) -> void: ## Appends a score to the save file.
	var scores = load_scores(game_mode)
	scores.append({ "name": username, "score": score })
	scores.sort_custom(func(a, b): return a["score"] > b["score"]) # High scores first
	_write_scores(game_mode, scores)

## Loads the score of the specified gamemode
func load_scores(game_mode: String) -> Array: ## Loads all scores from a save file.
	var path = _get_save_path(game_mode)
	if not FileAccess.file_exists(path):
		return []
	var file = FileAccess.open(path, FileAccess.READ)
	if file:
		var content = file.get_as_text()
		file.close()
		var parsed = JSON.parse_string(content)
		if typeof(parsed) == TYPE_ARRAY:
			return parsed
	return []

func _write_scores(game_mode: String, scores: Array) -> void:
	# Ensure directory exists
	DirAccess.make_dir_absolute(SAVE_DIR)
	var file = FileAccess.open(_get_save_path(game_mode), FileAccess.WRITE)
	if file:
		file.store_string(JSON.stringify(scores))
		file.close()

func get_leaderboard_as_text(game_mode: String, limit: int) -> String: ## Gets the top scores for a certain gamemode, and puts them into leaderboard format. The amount of top scores extracted is equal to limit.
	var scores = load_scores(game_mode)
	scores.sort_custom(func(a, b): return a["score"] > b["score"])  # Ensure sorted
	var text := ""
	for i in range(min(limit, scores.size())):
		var entry = scores[i]
		text += "%d. %s - %d\n" % [i + 1, entry["name"], entry["score"]]
	return text
