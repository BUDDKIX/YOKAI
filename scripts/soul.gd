extends CharacterBody2D

const SPEED: float = 125.0
const JUMP_VELOCITY: float = -300.0

@onready var sprite: AnimatedSprite2D = $AnimatedSprite2D


func _physics_process(delta: float) -> void:
	# Apply gravity while the player is in the air.
	if not is_on_floor():
		velocity += get_gravity() * delta

	# Jump when the player presses the jump button.
	if Input.is_action_just_pressed("ui_accept") and is_on_floor():
		velocity.y = JUMP_VELOCITY

	var direction = Input.get_axis("move_left", "move_right")

	if direction != 0:
		sprite.flip_h = direction < 0
		velocity.x = direction * SPEED
	else:
		velocity.x = move_toward(velocity.x, 0, SPEED)

	move_and_slide()

	# Play the animation that matches the player's movement.
	if not is_on_floor():
		sprite.play("jumping")
	elif direction == 0:
		sprite.play("idle")
	else:
		sprite.play("walking")
