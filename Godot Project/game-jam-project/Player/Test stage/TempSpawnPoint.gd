extends Marker2D


# Called when the node enters the scene tree for the first time.



func _on_area_2d_body_entered(_body: Node2D) -> void:
	Respawn.Current_Respawn_Point = self
