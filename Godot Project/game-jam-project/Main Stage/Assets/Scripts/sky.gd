extends Node2D


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	if DayNight.isDay:
		$DaySky.visible = true
		$NightSky.visible = false
		$AnimationPlayer.play("clouds")
	elif DayNight.isDay == false:
		$DaySky.visible = false
		$NightSky.visible = true
		$AnimationPlayer.play("stars")
