extends Control


@export var MainStage: PackedScene = load("res://Main Stage/Level/World.tscn")

func _ready() -> void:
	$Button.grab_focus()


func _on_button_pressed() -> void:
	$AnimationPlayer.play("leave")

func leave() -> void:
	get_tree().change_scene_to_packed(MainStage)
