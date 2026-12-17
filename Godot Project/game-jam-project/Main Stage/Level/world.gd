extends Node2D


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	Boss.fighting = false
	$Player/Death/AnimationPlayer.play("enter area")
	$Player/Camera2D.enabled = true
	
	if DayNight.isDay:
		$BGDay.visible = true
		$BGNight.visible = false
		$CanvasModulate.visible = false
	elif DayNight.isDay == false:
		$BGDay.visible = false
		$BGNight.visible = true
		$CanvasModulate.visible = true
