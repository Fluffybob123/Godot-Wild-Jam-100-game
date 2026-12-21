extends Node2D


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	Pause._start()
	Pause.enabled = true
	Boss.fighting = false
	$Player/Death/AnimationPlayer.play("enter area")
	$Player/Camera2D.enabled = true
	$End.visible = false
	

	if Respawn.Current_Spawn_Point == Vector2(0.0, 0.0):
		Respawn.Current_Respawn_Point = $RespawnPoints/RespawnPoint.position
		Respawn.Current_Spawn_Point = $RespawnPoints/RespawnPoint.position
	else :
		Respawn.Current_Respawn_Point = Respawn.Current_Spawn_Point
	
	
	$Player.position = Respawn.Current_Respawn_Point
	
	
	if DayNight.isDay:
		$CanvasModulate.visible = false
		$Player/Music/MainStageDay.volume_db = -80
		$Player/Music/MainStageDay.play()
	elif DayNight.isDay == false:
		$CanvasModulate.visible = true
		$Player/Music/MainStageNight.volume_db = -80
		$Player/Music/MainStageNight.play()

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
		Dark(9.0)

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


func _on_area_2d_area_entered(_area: Area2D) -> void:
	$End/AnimationPlayer.play("End")
	$Player.can_move = false
	$Player.can_jump = false
	Pause.enabled = false


func _on_button_4_pressed() -> void:
	get_tree().quit()


func Play_end() -> void:
	$Player/Music/MainStageDay.stop()
	$Player/Music/MainStageNight.stop()
	$Player/Music/End.play()
