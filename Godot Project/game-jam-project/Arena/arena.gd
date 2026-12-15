extends Node2D

var sun: PackedScene = load("res://Arena/Sun/Sun.tscn")

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	$Player/Camera2D.enabled = false
	$Player/Death/AnimationPlayer.play("enter area")
	Boss.fighting = true
	
	if  DayNight.isDay == true:
		$AnimationPlayer.play("SpawnSun")
	elif DayNight.isDay == false:
		spwan_moon()
	else:
		$Player.exit_arena(false, null)


func spwan_sun() -> void:
	var b = sun.instantiate()
	b.position = $Sun_moon_spawnpoint.position
	call_deferred("add_child", b)

func spwan_moon() -> void:
	pass
