extends TileMapLayer


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass


func _on_visible_on_screen_notifier_2d_screen_entered() -> void:
	var new_tile = self.duplicate()
	new_tile.position.x = position.x + 767
	get_parent().add_child(new_tile)

func _on_visible_on_screen_notifier_2d_screen_exited() -> void:
	queue_free()
