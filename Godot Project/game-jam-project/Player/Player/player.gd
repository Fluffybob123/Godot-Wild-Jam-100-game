extends CharacterBody2D


const SPEED = 300.0
const JUMP_VELOCITY = -400.0

var can_jump: bool

func _physics_process(delta: float) -> void:
	# Add the gravity.
	if not is_on_floor():
		velocity += get_gravity() * delta
	
	# Handle jump.
	if Input.is_action_just_pressed("Jump") and can_jump:
		can_jump = false
		velocity.y = JUMP_VELOCITY
	
	if is_on_floor():
		can_jump = true
	
	if not is_on_floor() and can_jump and $"Coyote Timer".is_stopped():
		$"Coyote Timer".start()
	
	# Get the input direction and handle the movement/deceleration.
	# As good practice, you should replace UI actions with custom gameplay actions.
	var direction := Input.get_axis("Left", "Right")
	if direction:
		velocity.x = direction * SPEED
	else:
		velocity.x = move_toward(velocity.x, 0, SPEED)
	
	move_and_slide()


func _on_coyote_timer_timeout() -> void:
	can_jump = false
