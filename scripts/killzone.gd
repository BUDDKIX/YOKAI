extends Area2D

@onready var timer: Timer = $Timer

func _on_body_entered(body: Node2D) -> void:
	
	if body is CharacterBody2D:
		print("YOU DIED!")
		Engine.time_scale = 0.5
		
		var player_collider := body.get_node_or_null("CollisionShape2D")
		if player_collider:
			player_collider.queue_free()
			
		timer.start()

func _on_timer_timeout() -> void:
	Engine.time_scale = 1.0
	get_tree().reload_current_scene()
