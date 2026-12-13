extends Area2D


# Called when the node enters the scene tree for the first time




func _on_body_entered(_body: Node2D) -> void:
	$"../Player".position = $"../Marker2D".position
