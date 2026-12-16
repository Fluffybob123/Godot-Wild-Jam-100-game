extends StaticBody2D


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	if DayNight.isDay:
		$Spikes.visible = false
	elif DayNight.isDay == false:
		$Spikes.visible = true
