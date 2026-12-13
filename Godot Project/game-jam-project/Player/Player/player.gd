extends CharacterBody2D


var max_speed = 350.0
var JUMP_VELOCITY = -490.0

@export var debug_move: Vector2

@export var can_jump: bool
@export var acceleration: float = 75
@export var air_drag: float = 30.0
@export_category("Ice")
@export var is_on_ice: bool
@export var ice_friction = 6
@export var ice_acceleration: float = 15.5

func _physics_process(delta: float) -> void:
	debug_move = velocity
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
	if is_on_ice and is_on_floor():
		if direction > 0:
			velocity.x = move_toward(velocity.x, max_speed, ice_acceleration)
		elif direction < 0:
			velocity.x = move_toward(velocity.x, -max_speed, ice_acceleration)
		else:
			velocity.x = move_toward(velocity.x, 0, ice_friction)
	
	elif is_on_floor():
		if direction > 0:
			velocity.x = move_toward(velocity.x, max_speed, acceleration)
		elif direction < 0:
			velocity.x = move_toward(velocity.x, -max_speed, acceleration)
		else:
			velocity.x = move_toward(velocity.x, 0, max_speed)
	elif not is_on_floor(): 
		if direction > 0:
			velocity.x = move_toward(velocity.x, max_speed, air_drag)
		elif direction < 0:
			velocity.x = move_toward(velocity.x, -max_speed, air_drag)
		else:
			velocity.x = move_toward(velocity.x, 0, air_drag)
			
	
	move_and_slide()


func _on_coyote_timer_timeout() -> void:
	can_jump = false


func _on_area_2d_body_entered(_body: Node2D) -> void:
	is_on_ice = true
func _on_area_2d_body_exited(_body: Node2D) -> void:
	is_on_ice = false
