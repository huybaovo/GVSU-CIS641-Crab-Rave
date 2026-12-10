extends TileMapLayer

func _on_visible_on_screen_notifier_2d_screen_entered() -> void:
	var new_tile = self.duplicate()
	new_tile.position.x = position.x + 864
	get_parent().add_child(new_tile)

func _on_visible_on_screen_notifier_2d_screen_exited() -> void:
	queue_free()
