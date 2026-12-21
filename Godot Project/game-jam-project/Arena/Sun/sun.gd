extends CharacterBody2D

@export var health: int = 10

@export var movementX: float = 0
@export var speed: float = 150
@export var max_speed: float = 250
@export var can_move: bool = true
@export var can_be_hit: bool = true
@export var gravity: float = 600
@export var gravity_enabled: bool = true
var rng = RandomNumberGenerator.new()

@export var projectile: PackedScene = load("res://Arena/Sun/Projectile.tscn")

func _ready() -> void:
	health = 10
	$cooldown.start(rng.randi_range(3, 5))
	$Projectile.start(rng.randi_range(2, 4))
	$Jump.start(rng.randf_range(1, 2))

func _physics_process(delta: float) -> void:
	
	velocity.x = movementX
	if can_move == false:
		movementX = 0
		velocity = Vector2(0, 0)
		gravity_enabled = false 
	
	if not is_on_floor() and gravity_enabled:
		velocity.y += gravity * delta
	if not is_on_floor() and  not gravity_enabled:
		var start_Y_velocity = velocity.y
		velocity.y = move_toward(start_Y_velocity, 0, 2) 
	
	
	if Input.is_action_just_pressed("Debug"):
		Dash_rng(false)
	
	move_and_slide()
	
	if not $AnimationPlayer.is_playing() and $Water_Detector.has_overlapping_areas():
		velocity.y += -500
		Dash_rng(true)
		$Jump.start(rng.randf_range(1, 2))

	if not $AnimationPlayer.is_playing() and is_on_floor() and gravity_enabled and can_move:
		if position.x < Boss.playerPos.x and $Water_AvoiderRight.has_overlapping_areas() == false:
			movementX = move_toward(0, max_speed, speed)
		elif position.x < Boss.playerPos.x and $Water_AvoiderRight.has_overlapping_areas() == true:
			movementX = 0
			if $cooldown.is_stopped():
				$cooldown.start(1)
		elif position.x > Boss.playerPos.x and $Water_AvoiderLeft.has_overlapping_areas() == false:
			movementX = move_toward(0, -max_speed, speed)
		elif position.x > Boss.playerPos.x and $Water_AvoiderLeft.has_overlapping_areas() == true:
			movementX = 0
			if $cooldown.is_stopped():
				$cooldown.start(1)
	elif not $AnimationPlayer.is_playing() and not is_on_floor() and gravity_enabled and can_move:
		if position.x < Boss.playerPos.x and $Water_AvoiderRight.has_overlapping_areas() == false:
			movementX = move_toward(0, max_speed, speed / 2)
		elif position.x < Boss.playerPos.x and $Water_AvoiderRight.has_overlapping_areas() == true:
			movementX = 0
			if $cooldown.is_stopped():
				$cooldown.start(1)
		elif position.x > Boss.playerPos.x and $Water_AvoiderLeft.has_overlapping_areas() == false:
			movementX = move_toward(0, -max_speed, speed / 2)
		elif position.x > Boss.playerPos.x and $Water_AvoiderLeft.has_overlapping_areas() == true:
			movementX = 0
			if $cooldown.is_stopped():
				$cooldown.start(1)
	elif not $AnimationPlayer.is_playing() and int(position.x) in range((int(Boss.playerPos.x) - 3), (int(Boss.playerPos.x) + 3)) :
		movementX = 0
	
	
	if not $AnimationPlayer.current_animation == "Idle" and is_on_floor() and (movementX == 0 or int(position.x) in range((int(Boss.playerPos.x) - 10), (int(Boss.playerPos.x) + 10))):
		$AnimatedSprite2D.play("Idle")
	elif not $AnimationPlayer.is_playing() and is_on_floor() and movementX > 0 and not $AnimatedSprite2D.animation == "WalkingRight":
		$AnimatedSprite2D.play("WalkingRight")
		$AnimatedSprite2D.flip_h = false
	elif not $AnimationPlayer.is_playing() and is_on_floor() and movementX < 0 and not $AnimatedSprite2D.animation == "WalkingLeft":
		$AnimatedSprite2D.play("WalkingLeft")
		$AnimatedSprite2D.flip_h = true
	elif not $AnimationPlayer.is_playing() and not is_on_floor() and movementX > 0 and not $AnimatedSprite2D.animation == "DashRight":
		$AnimatedSprite2D.play("DashRight")
		$AnimatedSprite2D.flip_h = false
	elif not $AnimationPlayer.is_playing() and not is_on_floor() and movementX < 0 and not $AnimatedSprite2D.animation == "DashLeft":
		$AnimatedSprite2D.play("DashLeft")
		$AnimatedSprite2D.flip_h = true
func Dash_rng(jumped: bool) -> void:
	if not $AnimationPlayer.is_playing():
		if jumped == false and Boss.playerPos.y < position.y:
			print("JumpDash")
			Jump()
		if position.x > Boss.playerPos.x:
			var direction = rng.randi_range(1, 4)
			print("position.x > 0")
			print(direction)
			if direction <= 3:
				Dash(false)
			elif direction > 3:
				Dash(true)
		elif position.x < Boss.playerPos.x:
			var direction = rng.randi_range(1, 4)
			print("position.x < 0")
			print(direction)
			if direction <= 3: 
				Dash(true)
			elif direction > 3:
				Dash(false)
		else:
			var direction = rng.randi_range(1, 2)
			print(direction)
			if direction == 1:
				Dash(false)
			elif direction == 2:
				Dash(true)

func Dash(direction_left: bool) -> void:
	if $AnimationPlayer.current_animation == "Idle":
		$AnimationPlayer.stop()

	if direction_left:
		if  not $AnimatedSprite2D.animation == "DashLeft" and can_move: 
			$AnimationPlayer.play("Dash_Left")
			$cooldown.start(rng.randi_range(3, 5))
	else:
		if not $AnimatedSprite2D.animation == "DashRight" and can_move:
			$AnimationPlayer.play("Dash_Right")
			$cooldown.start(rng.randi_range(3, 5))
		
		

func Jump() -> void:
	if not $AnimationPlayer.is_playing() and can_move and (is_on_floor() or $Water_Detector.has_overlapping_areas()):
		$Jump2.play()
		if position.y > 0 and Boss.playerPos.y < 0 :
			print("HighJump")
			velocity.y += -600
		else:
			print("LowJump")
			velocity.y += -500


func _on_cooldown_timeout() -> void:
	Dash_rng(false)


func _on_jump_timeout() -> void:
	if Boss.playerPos.y < position.y:
		print("jump")
		Jump()
		$Jump.start(rng.randf_range(1, 2))


func _on_hitbox_area_entered(_area: Area2D) -> void:
	if can_be_hit:
		health -= 1
		$hitbox/hit.play("hit")
		can_be_hit = false
		await get_tree().create_timer(0.2, true, false, true).timeout
		can_be_hit = true
	if health <= 0 and $"../Player".dead == false:
		$"../Player".beat_boss("sun")
		$AnimationPlayer.play("Death")
	
	

func _on_projectile_timeout() -> void:
	if is_on_floor() and not $AnimationPlayer.current_animation == "Dash_Left" and not $AnimationPlayer.current_animation == "Dash_Right":
		var b = projectile.instantiate()
		b.left = false
		get_parent().add_child(b)
		b.transform = $Left.global_transform
		var c = projectile.instantiate()
		c.left = false
		c.first = false
		get_parent().add_child(c)
		c.transform = $Right.global_transform
		
	$Projectile.start(rng.randi_range(2, 4))


func _on_water_detector_area_entered(_area: Area2D) -> void:
	_on_hitbox_area_entered(null)
	Jump()
