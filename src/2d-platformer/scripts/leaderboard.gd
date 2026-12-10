extends Control

@onready var score_list: VBoxContainer = $ScoreList
@onready var back_button: Button = $BackButton
const ROW_SCENE := preload("res://scenes/score_row.tscn")

const SAVE_PATH := "user://leaderboard.json"
const MAX_SCORES := 5

var scores: Array = []

func _ready() -> void:
	load_scores()
	display_scores()


func add_score(player_name: String, new_score: int) -> void:
	load_scores()
	scores.append({"name": player_name, "score": new_score})
	
	# sort highest to lowest
	scores.sort_custom(func(a, b): return a["score"] > b["score"])
	
	# keep only the top scores
	if scores.size() > MAX_SCORES:
		scores.resize(MAX_SCORES)
		
	save_scores()
	display_scores()

func display_scores() -> void:
	# Clear any existing rows inside ScoreList
	for child in score_list.get_children():
		child.queue_free()
		
	if scores.is_empty():
		var empty_label := Label.new()
		empty_label.text = "No scores yet!"
		empty_label.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
		score_list.add_child(empty_label)
		return

	# Populate ScoreList with your custom ScoreRow scenes
	for i in range(scores.size()):
		var entry = scores[i]
		var row = ROW_SCENE.instantiate()
		score_list.add_child(row)
		
		# Populate your Name and Score labels inside HBoxContainer
		row.get_node("HBoxContainer/Name").text = "%d. %s" % [i + 1, entry["name"]]
		row.get_node("HBoxContainer/Score").text = str(int(entry["score"]))
		
		# Optional: Highlight top 3 places
		if i == 0:
			row.modulate = Color.GOLD
		elif i == 1:
			row.modulate = Color.SILVER
		elif i == 2:
			row.modulate = Color("#cd7f32")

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

func _on_back_button_pressed() -> void:
	get_tree().change_scene_to_file("res://scenes/main_menu.tscn")
