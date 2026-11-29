extends Area2D

@onready var timer = $Timer
@onready var game_manager = get_tree().get_first_node_in_group("game_manager")

var triggered = false

func _on_body_entered(body):
	if triggered or not body is CharacterBody2D:
		return

	triggered = true
	print("YOU DIED!")
	Engine.time_scale = 0.5

	var collider = body.get_node_or_null("CollisionShape2D")
	if collider:
		collider.queue_free()

	timer.start()

func _on_timer_timeout():
	Engine.time_scale = 1.0
	if game_manager:
		game_manager.lose_seal()
	else:
		get_tree().reload_current_scene()
