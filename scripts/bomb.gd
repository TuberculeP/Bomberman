extends Area2D

@onready var trigger_timer: Timer = $Timer
@onready var animation_player: AnimationPlayer = $AnimationPlayer

func trigger():
	trigger_timer.start(3)


func _on_timer_timeout() -> void:
	animation_player.play("explode")

func on_animation_ends():
	queue_free()
