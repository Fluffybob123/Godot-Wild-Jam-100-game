extends Node2D


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	Boss.fighting = false
	$Player/Death/AnimationPlayer.play("enter area")
	$Player/Camera2D.enabled = true
	
	if Respawn.Current_Respawn_Point == null:
		Respawn.Current_Respawn_Point = $RespawnPoints/RespawnPoint/RespawnPoint
	
	if DayNight.isDay:
		$CanvasModulate.visible = false
	elif DayNight.isDay == false:
		$CanvasModulate.visible = true

@export var darkness = Color(0.70, 0.70, 0.70)
@export var darknessPosition: float = 3.0

func _process(_delta: float) -> void:
	$CanvasModulate.set_color(darkness)
	$Player/CanvasLayer/Sky/NightSky/CanvasModulate.set_color(darkness)


func Dark(Value: float) -> void:
	if DayNight.isDay == false:
		if darknessPosition < Value:
			$Darkness.play_section("Dark", darknessPosition, Value)
		elif darknessPosition > Value:
			$Darkness.play_section_backwards("Dark", Value, darknessPosition)
		darknessPosition = Value


func _on_dark_1_area_entered(area: Area2D) -> void:
	if area.get_parent() == $Player:
		Dark(10.0)

func _on_dark_2_area_entered(area: Area2D) -> void:
	if area.get_parent() == $Player:
		Dark(8.0)

func _on_dark_3_area_entered(area: Area2D) -> void:
	if area.get_parent() == $Player:
		Dark(7.0)

func _on_dark_4_area_entered(area: Area2D) -> void:
	if area.get_parent() == $Player:
		Dark(6.0) 

func _on_dark_5_area_entered(area: Area2D) -> void:
	if area.get_parent() == $Player:
		Dark(4.0) 

func _on_dark_area_exited(_area: Area2D) -> void:
	if not $Player/Darkness_Detector.has_overlapping_areas():
		Dark(3.0)
