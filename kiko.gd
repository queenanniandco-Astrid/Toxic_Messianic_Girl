extends CharacterBody3D

const SPEED = 8.0
const JUMP_VELOCITY = 6.0
const ACCEL = 10.0
const FRICTION = 5.0

func _physics_process(delta: float) -> void:
	# Add the gravity.
	if not is_on_floor():
		velocity += get_gravity() * delta

	# Handle jump.
	if Input.is_action_just_pressed("ui_accept") and is_on_floor():
		velocity.y = JUMP_VELOCITY

		# 1. Get the input direction
	var input_dir := Input.get_vector("ui_left", "ui_right", "ui_up", "ui_down")
	var direction := (transform.basis * Vector3(input_dir.x, 0, input_dir.y)).normalized()
	
# 2. Handle the movement an "Ghost Slide"
	if direction:
		velocity.x = lerp(velocity.x, direction.x * SPEED, ACCEL * delta)
		velocity.z = lerp(velocity.z, direction.z * SPEED, ACCEL * delta)
	else:
		velocity.x = lerp(velocity.x, 0.0, FRICTION * delta)
		velocity.z = lerp(velocity.z, 0.0, FRICTION * delta)

	move_and_slide()
