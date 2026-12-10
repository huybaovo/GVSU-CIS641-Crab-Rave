extends Area2D
@onready var animated_sprite_2d: AnimatedSprite2D = $AnimatedSprite2D
@onready var collect_sound: AudioStreamPlayer2D = $CollectSound
@onready var collision_shape_2d: CollisionShape2D = $CollisionShape2D


static var speed = 100


signal collected

func _ready() -> void:
	animated_sprite_2d.animation = "default"

func _physics_process(delta: float) -> void:
	position.x -= speed * delta

func _on_body_entered(_body: Node2D) -> void:
	self.visible = false
	collect_sound.play()
	collected.emit()
	call_deferred("_disable_collision")
	await collect_sound.finished
	queue_free()

func _disable_collision() -> void:
	collision_shape_2d.disabled = true

func _on_visible_on_screen_notifier_2d_screen_exited() -> void:
	if global_position.x < 0:
		queue_free()
