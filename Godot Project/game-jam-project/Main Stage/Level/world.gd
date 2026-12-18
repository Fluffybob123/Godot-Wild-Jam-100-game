extends Node2D


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	Boss.fighting = false
	$Player/Death/AnimationPlayer.play("enter area")
	$Player/Camera2D.enabled = true
	
	if Respawn.Current_Respawn_Point == null:
		Respawn.Current_Respawn_Point = $RespawnPoint/RespawnPoint
	
	if DayNight.isDay:
		$CanvasModulate.visible = false
	elif DayNight.isDay == false:
		$CanvasModulate.visible = true
