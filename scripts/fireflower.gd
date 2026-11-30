extends Node2D

const SPEED: float = 60.0

@onready var right_ray: RayCast2D = $raycast_right
@onready var left_ray: RayCast2D = $raycast_left
@onready var sprite: AnimatedSprite2D = $AnimatedSprite2D

var direction: int = 1


func _process(delta: float) -> void:
	# Turn around when the enemy reaches an obstacle.
	if right_ray.is_colliding():
		direction = -1
		sprite.flip_h = true

	if left_ray.is_colliding():
		direction = 1
		sprite.flip_h = false

	position.x += direction * SPEED * delta
