extends Node2D


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	Boss.fighting = false
	$Player/Death/AnimationPlayer.play("enter area")
	$Player/Camera2D.enabled = true
