extends Node2D

var sun: PackedScene = load("res://Arena/Sun/Sun.tscn")
var moon: PackedScene = load("res://Arena/Moon/moon.tscn")

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	$Player/Camera2D.enabled = false
	$Player/Death/AnimationPlayer.play("enter area")
	Boss.fighting = true
	
	if  DayNight.isDay == true:
		$Player.position = $"Spawn Day".position
		Respawn.Current_Respawn_Point = $"Spawn Day"
		$AnimationPlayer.play("SpawnSun")
		$CanvasModulate.visible = false
	elif DayNight.isDay == false:
		$Player.position = $"Spawn Night".position
		Respawn.Current_Respawn_Point = $"Spawn Night"
		$AnimationPlayer.play("SpawnMoon")
		$CanvasModulate.visible = true
	else:
		Respawn.Current_Respawn_Point = $"Spawn Day"
		$Player.exit_arena(false, null)


func spwan_sun() -> void:
	var b = sun.instantiate()
	b.position = $Sun_spawnpoint.position
	call_deferred("add_child", b)

func spwan_moon() -> void:
	var b = moon.instantiate()
	b.position = $Moon_spawnpoint.position
	call_deferred("add_child", b)
