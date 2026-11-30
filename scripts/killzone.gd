extends Area2D

@onready var timer: Timer = $Timer
@onready var game_manager = get_tree().get_first_node_in_group("game_manager")

var has_triggered: bool = false


func _on_body_entered(body: Node2D) -> void:
	if has_triggered or not body is CharacterBody2D:
		return

	has_triggered = true
	Engine.time_scale = 0.5

	# Disable the player's collision shape during the effect.
	var player_collider = body.get_node_or_null("CollisionShape2D")
	if player_collider:
		player_collider.queue_free()

	timer.start()


func _on_timer_timeout() -> void:
	Engine.time_scale = 1.0

	if game_manager:
		game_manager.lose_seal()
	else:
		get_tree().reload_current_scene()
