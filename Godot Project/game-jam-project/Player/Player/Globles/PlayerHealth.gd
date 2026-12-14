extends Node


@export var max_health: int = 5
@export var current_health: int

func _ready() -> void:
	current_health = max_health
