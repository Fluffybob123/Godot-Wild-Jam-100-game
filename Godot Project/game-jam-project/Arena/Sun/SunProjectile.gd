extends CharacterBody2D

 
@export var VELOCITY: float = 0
@export var left: bool
@export var relesed: bool = false
@export var first: bool = true

func _ready() -> void:

	$AnimatedSprite2D.play("FireBall")
	$wait.start()

func _physics_process(delta: float) -> void:
	position += transform.x * VELOCITY * delta 
	
	
	if relesed == false:
		look_at(Boss.playerPos)
	
	move_and_slide()


func _on_wait_timeout() -> void:
	if first:
		if left:
			relesed = true
			VELOCITY = 2000
			await get_tree().create_timer(5, true, false, true).timeout
			queue_free()
		else :
			relesed = true
			VELOCITY = 1500
			$Shot.play()
			await get_tree().create_timer(5, true, false, true).timeout
			queue_free()
	else :
		first = true
		$wait.start(1)
