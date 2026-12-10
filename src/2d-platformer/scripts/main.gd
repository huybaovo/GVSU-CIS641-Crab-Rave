extends Node2D
@onready var score_label: Label = $HUD/ScorePanel/ScoreLabel
@onready var game_over_vertical_container: VBoxContainer = $HUD/GameOverVerticalContainer
@onready var line_edit: LineEdit = $HUD/GameOverVerticalContainer/HBoxContainer/LineEdit
@onready var submit_button: Button = $HUD/GameOverVerticalContainer/HBoxContainer/SubmitButton


var score: int = 0

func _setup_level() -> void:
	# connect coins
	var coins = $Main.get_node_or_null("CoinSpawner")
	if coins:
		for coin in coins.get_children():
			coin.collected.connect(_increase_score)

#------------------
# SCORE
#------------------

func _increase_score() -> void:
	score += 1
	score_label.text = "Score: %s" % score

#------------------
# GAMEOVER HUD
#------------------
func _on_death_zone_body_entered(body: Node2D) -> void:
	if body is CharacterBody2D:
		game_over_vertical_container.visible = true
		get_tree().paused = true
		

func _on_submit_button_pressed() -> void:
	_submit_and_go_to_leaderboard()

func _on_text_submitted(_new_text: String) -> void:
	_submit_and_go_to_leaderboard()
	
func _submit_and_go_to_leaderboard() -> void:
	Global.add_score(line_edit.text, score)
	
	get_tree().paused = false
	get_tree().change_scene_to_file("res://scenes/leaderboard.tscn")

#------------------
# TO MAIN MENU
#------------------
func _on_back_button_pressed() -> void:
	get_tree().paused = false
	get_tree().change_scene_to_file("res://scenes/main_menu.tscn")
