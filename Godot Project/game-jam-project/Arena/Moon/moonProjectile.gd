extends CharacterBody2D

 
@export var VELOCITY: Vector2
@export var left: bool

func _ready() -> void:
	$Shot.play()
	$AnimatedSprite2D.play("Sickle")

func _physics_process(_delta: float) -> void:
	velocity = VELOCITY
	
	move_and_slide()


func _on_wait_timeout() -> void:
	if left:
		$AnimationPlayer.play("movingLeft")
	else :
		$AnimationPlayer.play("movingRight")
