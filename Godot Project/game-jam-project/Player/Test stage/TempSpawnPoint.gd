extends Marker2D


# Called when the node enters the scene tree for the first time.



func _on_area_2d_area_entered(_area: Area2D) -> void:
	Respawn.Current_Respawn_Point = get_parent().position
	Respawn.Current_Spawn_Point = get_parent().position
