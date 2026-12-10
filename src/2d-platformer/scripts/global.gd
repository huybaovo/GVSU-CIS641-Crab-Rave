extends Node

const SAVE_PATH := "user://leaderboard.json"
const MAX_SCORES := 5

var current_score: int = 0
var scores: Array = []

func _ready() -> void:
	load_scores()

func add_score(player_name: String, new_score: int) -> void:
	load_scores()
	
	# Default to "Player" if the LineEdit was left blank
	var clean_name := player_name.strip_edges()
	if clean_name.is_empty():
		clean_name = "Player"
		
	scores.append({"name": clean_name, "score": new_score})
	scores.sort_custom(func(a, b): return a["score"] > b["score"])
	
	if scores.size() > MAX_SCORES:
		scores.resize(MAX_SCORES)
		
	save_scores()

func save_scores() -> void:
	var file := FileAccess.open(SAVE_PATH, FileAccess.WRITE)
	if file:
		file.store_string(JSON.stringify(scores))

func load_scores() -> void:
	if not FileAccess.file_exists(SAVE_PATH):
		scores = []
		return
	var file := FileAccess.open(SAVE_PATH, FileAccess.READ)
	if file:
		var parsed = JSON.parse_string(file.get_as_text())
		if typeof(parsed) == TYPE_ARRAY:
			scores = parsed
