extends Node

@export var Current_Spawn_Point: Vector2
@export var Current_Respawn_Point: Vector2
@export var Player: CharacterBody2D


func Death() -> void:
	Player.position = Current_Respawn_Point
	PlayerHealth.current_health = PlayerHealth.max_health
