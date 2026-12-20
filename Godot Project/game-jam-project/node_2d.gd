extends Node2D

var Stage: PackedScene = load("res://Main Stage/Level/World.tscn")

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	Pause.enabled = false
	if DayNight.isDay:
		$AnimationPlayer.play("animation_2")
	else:
		$AnimationPlayer.play("animation")

func end() -> void:
	get_tree().change_scene_to_packed(Stage)


func _on_animation_player_animation_finished(_anim_name: StringName) -> void:
	end()
