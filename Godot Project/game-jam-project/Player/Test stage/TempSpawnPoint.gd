extends Marker2D


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	Respawn.Current_Respawn_Point = self
