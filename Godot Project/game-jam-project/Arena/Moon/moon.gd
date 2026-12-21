extends CharacterBody2D

@export var health: int = 15

@export var movementX: float = 0
@export var speed: float = 180
@export var max_speed: float = 300
@export var can_move: bool = true
@export var Idle: bool = false
@export var gravity: float = 600
@export var gravity_enabled: bool = true
var rng = RandomNumberGenerator.new()

@export var projectile: PackedScene = load("res://Arena/Moon/Projectile.tscn")

func _ready() -> void:
	health = 15
	$cooldown.start(rng.randi_range(3, 5))
	$Jump.start(rng.randf_range(1, 2))
	$IdleCooldown.start(rng.randf_range(5, 6))
	$Projectile.start(rng.randi_range(2, 4))

func _physics_process(delta: float) -> void:
	
	velocity.x = movementX
	if can_move == false:
		movementX = 0
		velocity = Vector2(0, 0)
		gravity_enabled = false 
	
	if Idle == true:
		movementX = 0
		velocity = Vector2(0, 0)
	
	
	if not is_on_floor() and gravity_enabled:
		velocity.y += gravity * delta
	if not is_on_floor() and  not gravity_enabled:
		var start_Y_velocity = velocity.y
		velocity.y = move_toward(start_Y_velocity, 0, 2) 
	
	
	move_and_slide()
	
	
	if not $AnimationPlayer.is_playing() and is_on_floor() and gravity_enabled and can_move and not Idle and not int(position.x) in range((int(Boss.playerPos.x) - 10), (int(Boss.playerPos.x) + 10)):
		if position.x < Boss.playerPos.x:
			movementX = move_toward(0, max_speed, speed)
			if $cooldown.is_stopped():
				$cooldown.start(1)
		elif position.x > Boss.playerPos.x:
			movementX = move_toward(0, -max_speed, speed)
			if $cooldown.is_stopped():
				$cooldown.start(1)
	elif not $AnimationPlayer.is_playing() and not is_on_floor() and gravity_enabled and can_move and not Idle and not int(position.x) in range((int(Boss.playerPos.x) - 10), (int(Boss.playerPos.x) + 10)):
		if position.x < Boss.playerPos.x:
			movementX = move_toward(0, max_speed, speed / 2)
			if $cooldown.is_stopped():
				$cooldown.start(1)
		elif position.x > Boss.playerPos.x:
			movementX = move_toward(0, -max_speed, speed / 2)
			if $cooldown.is_stopped():
				$cooldown.start(1)
	elif not $AnimationPlayer.is_playing() and int(position.x) in range((int(Boss.playerPos.x) - 3), (int(Boss.playerPos.x) + 3)) :
		movementX = 0
	
	
	if not $AnimationPlayer.current_animation == "Idle" and is_on_floor() and (movementX == 0 or int(position.x) in range((int(Boss.playerPos.x) - 10), (int(Boss.playerPos.x) + 10))):
		$AnimatedSprite2D.play("Idle")
	elif not $AnimationPlayer.is_playing() and is_on_floor() and movementX > 0 and not $AnimatedSprite2D.animation == "WalkingRight":
		$AnimatedSprite2D.play("WalkingRight")
		$AnimatedSprite2D.flip_h = true
	elif not $AnimationPlayer.is_playing() and is_on_floor() and movementX < 0 and not $AnimatedSprite2D.animation == "WalkingLeft":
		$AnimatedSprite2D.play("WalkingLeft")
		$AnimatedSprite2D.flip_h = false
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
		
		if position.x <= -544.0:
			Dash(true)
		elif position.x >= 544.0:
			Dash(false)
		elif position.x > Boss.playerPos.x:
			Dash(false)
		elif position.x < Boss.playerPos.x:
			Dash(true)
		else:
			var direction = rng.randi_range(1, 2)
			print(direction)
			if direction == 1:
				Dash(false)
			elif direction == 2:
				Dash(true)

func Dash(direction_left: bool) -> void:
	if direction_left:
		if not $AnimationPlayer.is_playing() and can_move and not Idle: 
			$AnimationPlayer.play("Dash_Left")
			$cooldown.start(rng.randi_range(3, 5))
	else:
		if not $AnimationPlayer.is_playing() and can_move and not Idle:
			$AnimationPlayer.play("Dash_Right")
			$cooldown.start(rng.randi_range(3, 5))
		
		


func _on_cooldown_timeout() -> void:
	Dash_rng(false)

func Jump() -> void:
	if not $AnimationPlayer.is_playing() and can_move and not Idle and is_on_floor():
		$Jump2.play()
		if position.x <= -544 or position.x >= 544.0:
			velocity.y += -600
		else:
			velocity.y += -150

func _on_jump_timeout() -> void:
	if Boss.playerPos.y < position.y:
		print("jump")
		Jump()
		$Jump.start(rng.randf_range(1, 2))

@export var can_be_hit: bool = true

func _on_hitbox_area_entered(_area: Area2D) -> void:
	if can_be_hit:
		health -= 1
		$hitbox/hit.play("hit")
		can_be_hit = false
		await get_tree().create_timer(0.2, true, false, true).timeout
		can_be_hit = true
	if health <= 0 and $"../Player".dead == false:
		$"../Player".beat_boss("moon")
		$AnimationPlayer.play("Death")


func _on_idle_cooldown_timeout() -> void:
	if not $AnimationPlayer.is_playing() and is_on_floor():
		Idle = true
	$Idle.start()

func _on_idle_timeout() -> void:
	Idle = false
	$IdleCooldown.start(rng.randf_range(5, 6))


func _on_projectile_timeout() -> void:
	if is_on_floor() and not $AnimationPlayer.current_animation == "Dash_Left" and not $AnimationPlayer.current_animation == "Dash_Right":
		if $AnimatedSprite2D.flip_h == true:
			var b = projectile.instantiate()
			b.left = false
			get_tree().root.add_child(b)
			b.transform = $AnimatedSprite2D/Right.global_transform
		else:
			var b = projectile.instantiate()
			b.left = true
			get_tree().root.add_child(b)
			b.transform = $AnimatedSprite2D/Left.global_transform
		
	$Projectile.start(rng.randi_range(2, 4))
