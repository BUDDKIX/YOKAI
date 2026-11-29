extends Area2D



func _on_body_entered(_body: Node2D) -> void:
	print("1+ ember")
	queue_free()
