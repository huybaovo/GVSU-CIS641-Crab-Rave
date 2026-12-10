extends Node2D

var coin_scene: PackedScene = preload("res://scenes/coin.tscn")
@export var y_offset_up: float = 60.0
@export var y_offset_down: float = 0

func _on_timer_timeout() -> void:
	if not coin_scene:
		print("Error: coin_scene is empty")
		return
		
	var new_coin = coin_scene.instantiate()
	var random_y = global_position.y + randf_range(-y_offset_up, y_offset_down)
	new_coin.global_position = Vector2(global_position.x, random_y)
	
	new_coin.collected.connect(get_parent()._increase_score)
	
	get_parent().add_child(new_coin)
