extends Node


@export var Current_Respawn_Point: Marker2D
@export var Player: CharacterBody2D


func Death() -> void:
	Player.position = Current_Respawn_Point.get_parent().position
	PlayerHealth.current_health = PlayerHealth.max_health
