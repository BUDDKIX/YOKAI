extends CharacterBody2D


const SPEED = 125.0
const JUMP_VELOCITY = -300.0

@onready var anim:AnimatedSprite2D =$AnimatedSprite2D

func _physics_process(delta: float) -> void:
	# Add the gravity.
	if not is_on_floor():
		velocity += get_gravity() * delta

	# Handle jump.
	if Input.is_action_just_pressed("ui_accept") and is_on_floor():
		velocity.y = JUMP_VELOCITY

	# Gets the input direction.
	var direction := Input.get_axis("move_left", "move_right")
	
	# Flip movement
	if direction > 0:
		anim.flip_h = false	
	elif direction < 0:
		anim.flip_h = true
	
	# Apply movement
	if direction:
		velocity.x = direction * SPEED
	else:
		velocity.x = move_toward(velocity.x, 0, SPEED)

	move_and_slide()
	
	#walking-animation
	if is_on_floor() and abs(velocity.x) > 1.0:
		if anim.animation != "walking":
			anim.play("walking")
	else:
		if anim.animation != "idle":
			anim.play("idle")
