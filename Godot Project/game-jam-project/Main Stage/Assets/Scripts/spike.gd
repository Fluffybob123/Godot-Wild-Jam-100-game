extends Area2D


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	if DayNight.isDay:
		visible = false
		$CollisionShape2D.disabled = true
	else :
		visible = true
		$CollisionShape2D.disabled = false
