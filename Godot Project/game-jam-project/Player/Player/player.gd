extends CharacterBody2D

var mainStage: PackedScene = load("res://Main Stage/Level/World.tscn")
var NightDaySwitch: PackedScene = load("res://DayNight/time_change.tscn")
var arena: PackedScene = load("res://Arena/Arena.tscn")

@export_category("Movement")
@export var max_speed_right = 350.0
@export var max_speed_left = 350.0
@export var jump_velocity = -590.0
@export var can_jump: bool
@export var can_move: bool = true
@export var can_take_dmg: bool = true
@export var frozen: bool = false
@export var acceleration: float = 75
@export var friction: float = 150
@export var gravity: float = 980
@export var air_drag: float = 30.0
@export var stop_speed: float = 0
@export_category("Ice")
@export var is_on_ice: bool
@export var ice_friction = 6
@export var ice_acceleration: float = 15.5
@export_category("Day")
@export var day_max_speed = 475.0
@export var day_jump_velocity = -680.0
@export var day_acceleration: float = 75
@export var day_friction: float = 150
@export var day_gravity: float = 1080
@export var day_air_drag: float = 30.0
@export var wind: bool = false
@export var wind_speed: float =  300
@export var wind_slowdown: float =  150
@export_category("Night")
@export var night_max_speed = 350.0
@export var night_jump_velocity = -520.0
@export var night_acceleration: float = 30.0
@export var night_friction: float = 25
@export var night_gravity: float = 400.0
@export var night_air_drag: float = 10
@export_category("Water")
@export var water_max_speed = 200
@export var water_jump_velocity = -370
@export var water_gravity: float = 1200.0
@export var water_acceleration: float = 20

var left: bool = true

func _ready() -> void:
	DayNight.timeChange.connect(time_change.bind())
	if Boss.fighting:
		$Camera2D.enabled = false
		$CanvasLayer/Sky/AnimationPlayer.speed_scale = 1.5
	else:
		$Camera2D.enabled = true 
		$CanvasLayer/Sky.visible = true
	Boss.playerPos = position
	
	#Changes for night
	if DayNight.isDay == false:
		$PointLight2D.enabled = true
		max_speed_right = night_max_speed
		max_speed_left = night_max_speed
		jump_velocity = night_jump_velocity
		acceleration = night_acceleration
		friction = night_friction
		air_drag = night_air_drag
		gravity = night_gravity
	else:
		$PointLight2D.enabled = false
		max_speed_right = day_max_speed
		max_speed_left = day_max_speed
		jump_velocity = day_jump_velocity
		acceleration = day_acceleration
		friction = day_friction
		gravity = day_gravity
		air_drag = day_air_drag

func time_change():
	#Changes for night
	if DayNight.isDay == false:
		max_speed_right = night_max_speed
		max_speed_left = night_max_speed
		jump_velocity = night_jump_velocity
		acceleration = night_acceleration
		friction = night_friction
		air_drag = night_air_drag
		gravity = night_gravity
	else:
		max_speed_left = day_max_speed
		max_speed_right = day_max_speed
		jump_velocity = day_jump_velocity
		acceleration = day_acceleration
		friction = day_friction
		gravity = day_gravity
		air_drag = day_air_drag

func _physics_process(delta: float) -> void:
	#debug \/
	if Input.is_action_just_pressed("Debug") and not DayNight.isDay:
		DayNight.set_day()
	elif Input.is_action_just_pressed("Debug") and DayNight.isDay:
		DayNight.set_night()
	
	
	
	#if Input.is_action_just_pressed("Debug"):
	#	if wind:
	#		wind = false
	#		if DayNight.isDay:
	#			max_speed_left = day_max_speed
	#			max_speed_right = day_max_speed
	#		else :
	#			max_speed_right = night_max_speed
	#			max_speed_left = night_max_speed
	#	else :
	#		wind = true
	#		max_speed_left = (day_max_speed - wind_speed)
	#		max_speed_right = (day_max_speed + wind_speed)
	#debug /\
	
	#wind \/
	if wind:
		stop_speed = wind_speed
		$CanvasLayer/Sky/AnimationPlayer.speed_scale = 1.5
	else :
		stop_speed = 0
		$CanvasLayer/Sky/AnimationPlayer.speed_scale = 1
	#wind /\
	
	
	Boss.playerPos = position
	if velocity.x > 1000:
		velocity.x = 999
	elif velocity.x < -1000:
		velocity.x = -999
	
	if velocity.y > 1000:
		velocity.y = 999
	elif velocity.y < -1000:
		velocity.y = -999
	
	if is_on_floor():
		can_jump = true
	# Add the gravity.
	if not is_on_floor():
		velocity += Vector2(0, gravity) * delta
	
																			
	#Animation \/
	if left:
		$Sprites/Idle.flip_h = false
	else:
		$Sprites/Idle.flip_h = true
	
	if not $Sprites/AnimationPlayer.current_animation == "Swing Left" and not $Sprites/AnimationPlayer.current_animation == "Swing Right" and not $Sprites/AnimationPlayer.current_animation == "Swing Down" and not $Sprites/AnimationPlayer.current_animation == "Swing Up" and not$Sprites/AnimationPlayer.current_animation == "EndGame":
		if (velocity == Vector2(0, 0) or (is_on_ice and not Input.is_action_pressed("Left") and not Input.is_action_pressed("Jump") and not Input.is_action_pressed("Right"))) and is_on_floor() and $Sprites/AnimationPlayer.current_animation != "Idle":
			$Sprites/AnimationPlayer.play("Idle")
		if velocity.y < 0 and velocity.x < 0 and $Sprites/AnimationPlayer.current_animation != "Jump Left":
			$Sprites/AnimationPlayer.play("Jump Left")
			left = true
		elif velocity.y < 0 and velocity.x > 0 and $Sprites/AnimationPlayer.current_animation != "Jump Right":
			$Sprites/AnimationPlayer.play("Jump Right")
			left = false
		elif velocity.y < 0 and velocity.x == 0 and ($Sprites/AnimationPlayer.current_animation != "Jump Right" or $Sprites/AnimationPlayer.current_animation != "Jump Left"):
			if left:
				$Sprites/AnimationPlayer.play("Jump Left")
			elif left == false:
				$Sprites/AnimationPlayer.play("Jump Right")
		elif velocity.y > 0 and velocity.x < 0 and $Sprites/AnimationPlayer.current_animation != "Falling Left":
			$Sprites/AnimationPlayer.play("Falling Left")
			left = true
		elif velocity.y > 0 and velocity.x > 0 and $Sprites/AnimationPlayer.current_animation != "Falling Right":
			$Sprites/AnimationPlayer.play("Falling Right")
			left = false
		elif velocity.y > 0 and velocity.x == 0 and ($Sprites/AnimationPlayer.current_animation != "Falling Right" or $Sprites/AnimationPlayer.current_animation != "Falling Left"):
			if left:
				$Sprites/AnimationPlayer.play("Falling Left")
			elif left == false:
				$Sprites/AnimationPlayer.play("Falling Right")
	#Animation /\
																			
	# jump \/
	if Input.is_action_just_pressed("Jump") and can_jump == true and can_move:
		$SFX/Jump.play()
		if left:
			if not $Sprites/AnimationPlayer.current_animation == "Swing Left" and not $Sprites/AnimationPlayer.current_animation == "Swing Right" and not $Sprites/AnimationPlayer.current_animation == "Swing Down" and not $Sprites/AnimationPlayer.current_animation == "Swing Up" and not$Sprites/AnimationPlayer.current_animation == "EndGame":
				$Sprites/AnimationPlayer.play("Jump Left")
		else:
			if not $Sprites/AnimationPlayer.current_animation == "Swing Left" and not $Sprites/AnimationPlayer.current_animation == "Swing Right" and not $Sprites/AnimationPlayer.current_animation == "Swing Down" and not $Sprites/AnimationPlayer.current_animation == "Swing Up" and not$Sprites/AnimationPlayer.current_animation == "EndGame":
				$Sprites/AnimationPlayer.play("Jump Right")
		velocity.y = jump_velocity
		can_jump = false
	 #jump /\
	
	
	if not is_on_floor() and can_jump == true and $"Coyote Timer".is_stopped():
		$"Coyote Timer".start()
	
	
	# Get the input direction and handle the acceleration/deceleration.
	var direction := Input.get_axis("Left", "Right")
	if velocity.x > 0 and can_move and is_on_floor():
		if not $Sprites/AnimationPlayer.current_animation == "Swing Left" and not $Sprites/AnimationPlayer.current_animation == "Swing Right" and not $Sprites/AnimationPlayer.current_animation == "Swing Down" and not $Sprites/AnimationPlayer.current_animation == "Swing Up":
			$Sprites/AnimationPlayer.play("Run Right")
		left = false
	elif velocity.x < 0 and can_move and is_on_floor():
		if not $Sprites/AnimationPlayer.current_animation == "Swing Left" and not $Sprites/AnimationPlayer.current_animation == "Swing Right" and not $Sprites/AnimationPlayer.current_animation == "Swing Down" and not $Sprites/AnimationPlayer.current_animation == "Swing Up":
			$Sprites/AnimationPlayer.play("Run Left")
		left = true

																			
	#friction \/
	if is_on_ice and is_on_floor():
		if direction > 0 and can_move:
			velocity.x = move_toward(velocity.x, max_speed_right, ice_acceleration)
		elif direction < 0 and can_move:
			velocity.x = move_toward(velocity.x, -max_speed_left, ice_acceleration)
		else:
			velocity.x = move_toward(velocity.x, stop_speed, ice_friction)
	elif is_on_floor():
		if direction > 0 and can_move:
			velocity.x = move_toward(velocity.x, max_speed_right, acceleration)
		elif direction < 0 and can_move:
			velocity.x = move_toward(velocity.x, -max_speed_left, acceleration)
		else:
			velocity.x = move_toward(velocity.x, stop_speed, friction)
	elif not is_on_floor(): 
		if direction > 0 and can_move:
			velocity.x = move_toward(velocity.x, max_speed_right, air_drag)
		elif direction < 0 and can_move:
			velocity.x = move_toward(velocity.x, -max_speed_left, air_drag)
		else:
			velocity.x = move_toward(velocity.x, stop_speed, air_drag)
			
	
	#friction /\
																				
	#wind \/
	if wind == false:
		if DayNight.isDay:
			max_speed_left = day_max_speed
			max_speed_right = day_max_speed
		else :
				max_speed_right = night_max_speed
				max_speed_left = night_max_speed
	else :
			max_speed_left = (day_max_speed - wind_slowdown)
			max_speed_right = (day_max_speed + wind_speed)
	
	#wind /\
																				
	
	move_and_slide()
	
	
																				
	#Sword \/
	if Input.is_action_just_pressed("Swing") and Input.is_action_pressed("Left") and not Input.is_action_pressed("Down") and not Input.is_action_pressed("Up") and $Sword/Cooldown.is_stopped() and not $Sword/SwingAnimationPlayer.is_playing() and not$Sprites/AnimationPlayer.current_animation == "EndGame":
		$Sword/SwingAnimationPlayer.play("SwingLeft")
		$Sprites/AnimationPlayer.stop()
		$Sprites/AnimationPlayer.play("Swing Left")
		$SFX/SwingSide.play()
	if Input.is_action_just_pressed("Swing") and Input.is_action_pressed("Right") and not Input.is_action_pressed("Down") and not Input.is_action_pressed("Up") and $Sword/Cooldown.is_stopped() and not $Sword/SwingAnimationPlayer.is_playing() and not$Sprites/AnimationPlayer.current_animation == "EndGame":
		$Sword/SwingAnimationPlayer.play("SwingRight")
		$Sprites/AnimationPlayer.stop()
		$Sprites/AnimationPlayer.play("Swing Right")
		$SFX/SwingSide.play()
	if Input.is_action_just_pressed("Swing") and Input.is_action_pressed("Up") and not Input.is_action_pressed("Left") and not Input.is_action_pressed("Right") and $Sword/Cooldown.is_stopped() and not $Sword/SwingAnimationPlayer.is_playing() and not$Sprites/AnimationPlayer.current_animation == "EndGame":
		$Sword/SwingAnimationPlayer.play("SwingUp")
		$Sprites/AnimationPlayer.stop()
		$Sprites/AnimationPlayer.play("Swing Up")
		$SFX/SwingUp.play()
	if Input.is_action_just_pressed("Swing") and Input.is_action_pressed("Up") and Input.is_action_pressed("Left") and $Sword/Cooldown.is_stopped() and not $Sword/SwingAnimationPlayer.is_playing() and not$Sprites/AnimationPlayer.current_animation == "EndGame":
		$Sword/SwingAnimationPlayer.play("SwingUp")
		$Sprites/AnimationPlayer.stop()
		$Sprites/AnimationPlayer.play("Swing Up")
		$SFX/SwingUp.play()
	if Input.is_action_just_pressed("Swing") and Input.is_action_pressed("Up") and Input.is_action_pressed("Right") and $Sword/Cooldown.is_stopped() and not $Sword/SwingAnimationPlayer.is_playing() and not$Sprites/AnimationPlayer.current_animation == "EndGame":
		$Sword/SwingAnimationPlayer.play("SwingUp")
		$Sprites/AnimationPlayer.stop()
		$Sprites/AnimationPlayer.play("Swing Up")
		$SFX/SwingUp.play()
	#if Input.is_action_just_pressed("Swing") and Input.is_action_pressed("Up") and Input.is_action_pressed("Left") and $Sword/Cooldown.is_stopped() and not $Sword/SwingAnimationPlayer.is_playing() and not$Sprites/AnimationPlayer.current_animation == "EndGame":
	#	$Sword/SwingAnimationPlayer.play("SwingUpLeft")
	#if Input.is_action_just_pressed("Swing") and Input.is_action_pressed("Up") and Input.is_action_pressed("Right") and $Sword/Cooldown.is_stopped() and not $Sword/SwingAnimationPlayer.is_playing() and not$Sprites/AnimationPlayer.current_animation == "EndGame":
	#	$Sword/SwingAnimationPlayer.play("SwingUpRight")
	if Input.is_action_just_pressed("Swing") and Input.is_action_pressed("Down") and not Input.is_action_pressed("Left") and not Input.is_action_pressed("Right") and not is_on_floor() and $Sword/Cooldown.is_stopped() and not $Sword/SwingAnimationPlayer.is_playing() and not$Sprites/AnimationPlayer.current_animation == "EndGame":
		$Sword/SwingAnimationPlayer.play("SwingDown")
		$Sprites/AnimationPlayer.stop()
		$Sprites/AnimationPlayer.play("Swing Down")
		$SFX/Swing.play()
	if Input.is_action_just_pressed("Swing") and Input.is_action_pressed("Down") and Input.is_action_pressed("Left") and not is_on_floor() and $Sword/Cooldown.is_stopped() and not $Sword/SwingAnimationPlayer.is_playing() and not$Sprites/AnimationPlayer.current_animation == "EndGame":
		$Sword/SwingAnimationPlayer.play("SwingDown")
		$Sprites/AnimationPlayer.stop()
		$Sprites/AnimationPlayer.play("Swing Down")
		$SFX/Swing.play()
	if Input.is_action_just_pressed("Swing") and Input.is_action_pressed("Down") and Input.is_action_pressed("Right") and not is_on_floor() and $Sword/Cooldown.is_stopped() and not $Sword/SwingAnimationPlayer.is_playing() and not$Sprites/AnimationPlayer.current_animation == "EndGame" and not$Sprites/AnimationPlayer.current_animation == "EndGame":
		$Sword/SwingAnimationPlayer.play("SwingDown")
		$Sprites/AnimationPlayer.stop()
		$Sprites/AnimationPlayer.play("Swing Down")
		$SFX/Swing.play()
	#if Input.is_action_just_pressed("Swing") and Input.is_action_pressed("Down") and Input.is_action_pressed("Left") and not is_on_floor() and $Sword/Cooldown.is_stopped() and not $Sword/SwingAnimationPlayer.is_playing() and not$Sprites/AnimationPlayer.current_animation == "EndGame":
	#	$Sword/SwingAnimationPlayer.play("SwingDownLeft")
	#if Input.is_action_just_pressed("Swing") and Input.is_action_pressed("Down") and Input.is_action_pressed("Right") and not is_on_floor() and $Sword/Cooldown.is_stopped() and not $Sword/SwingAnimationPlayer.is_playing() and not$Sprites/AnimationPlayer.current_animation == "EndGame":
	#	$Sword/SwingAnimationPlayer.play("SwingDownRight")
	#Sword /\
																				
	#fight
	if Input.is_action_just_pressed("Fight") and Boss.fighting == false:
		$UI/Fight.visible = true

func _on_coyote_timer_timeout() -> void:
	can_jump = false

func _on_ice_detector_body_entered(_body: Node2D) -> void:
	if $Ice_Detector.has_overlapping_bodies():
		is_on_ice = true
func _on_ice_detector_body_exited(_body: Node2D) -> void:
	if not $Ice_Detector.has_overlapping_bodies():
		is_on_ice = false

func _on_water_detector_area_entered(_area: Area2D) -> void:
	max_speed_left = water_max_speed
	max_speed_right = water_max_speed
	gravity = water_gravity
	acceleration = water_acceleration
	jump_velocity = water_jump_velocity


func _on_water_detector_area_exited(_area: Area2D) -> void:
	if DayNight.isDay == true:
		max_speed_left = day_max_speed
		max_speed_right = day_max_speed
		gravity = day_gravity
		acceleration = day_acceleration
		jump_velocity = day_jump_velocity
	else:
		max_speed_left = night_max_speed
		max_speed_right = night_max_speed
		gravity = night_gravity
		acceleration = night_acceleration
		jump_velocity = night_jump_velocity

func _on_drowning_detector_area_entered(_area: Area2D) -> void:
	player_death()

func _on_spike_detector_area_entered(_area: Area2D) -> void:
	take_dmg()


#func _on_spike_detector_body_entered(_body: Node2D) -> void:
#	take_dmg()

func take_dmg():
	if can_take_dmg:
		PlayerHealth.current_health -= 1
		if PlayerHealth.current_health <= 0:
			player_death()
		$Iframes.start()
		can_take_dmg = false
		$SFX/GetHit.play()
		$Hit/AnimationPlayer.play("hit")
		$UI/Health/AnimationPlayer.play(str(PlayerHealth.current_health))
		FreezeFrame.freeze_frame(0.1, 0.05)
		velocity = -velocity
		velocity.x *= 1.5
		can_move = false
		
		$Hit/HitStun.start()

func _on_hit_stun_timeout() -> void:
	can_move = true
																				
#wind \/

func switch_wind(turnOn: bool) -> void:
	if turnOn == false and DayNight.isDay:
		wind = false
		$CanvasLayer/Sky/DaySky/Wind.visible = false
	elif turnOn and DayNight.isDay :
			wind = true
			$CanvasLayer/Sky/DaySky/Wind.visible = true

func _on_wind_detector_area_entered(_area: Area2D) -> void:
	switch_wind(true)


func _on_wind_detector_area_exited(_area: Area2D) -> void:
	switch_wind(false)

#wind /\
																				
#Death/Respawn \/

@export var dead: bool = false

func player_death():
	if Boss.fighting and not $Death/AnimationPlayer.is_playing():
		dead = true
		$"../AnimationPlayer".play("Death")
	elif not $Death/AnimationPlayer.is_playing():
		dead = true
		$Death/AnimationPlayer.play("Death")

func player_respawn():
	Respawn.Player = self
	Respawn.Death()

#Death/Respawn /\
																				


func beat_boss(boss: String) -> void:
	if boss == "sun":
		$Death/AnimationPlayer.play("Beat_boss_sun")
	elif boss == "moon":
		$Death/AnimationPlayer.play("Beat_boss_moon")

func enter_arena() -> void:
	PlayerHealth.current_health = PlayerHealth.max_health
	get_tree().change_scene_to_packed(arena)

func exit_arena(boss_defeated: bool, boss: String) -> void:
	PlayerHealth.current_health = PlayerHealth.max_health
	if boss == "sun" and boss_defeated:
		DayNight.set_night()
		get_tree().change_scene_to_packed(NightDaySwitch)
	elif boss == "moon" and boss_defeated:
		DayNight.set_day()
		get_tree().change_scene_to_packed(NightDaySwitch)
	elif not boss_defeated:
		get_tree().change_scene_to_packed(mainStage)

#fight

func _on_button_visibility_changed() -> void:
	if $UI/Fight.visible == true:
		can_move = false
		$UI/Fight/VSplitContainer/VBoxContainer2/Challenge.grab_focus()



func _on_cancel_pressed() -> void:
	$UI/Fight/VSplitContainer/VBoxContainer2/Challenge.release_focus()
	$UI/Fight/VSplitContainer/VBoxContainer2/Cancel.release_focus()
	can_move = true
	$UI/Fight.visible = false


func _on_challenge_pressed() -> void:
	enter_arena()


func _on_iframes_timeout() -> void:
	can_take_dmg = true


func _on_bounce_detector_body_entered(_body: Node2D) -> void:
	$Bounce_Detector/Timer.start()


func _on_timer_timeout() -> void:
	velocity.y += (jump_velocity * 1.5)

func EndGame() -> void:
	$Sprites/AnimationPlayer.play("EndGame")
