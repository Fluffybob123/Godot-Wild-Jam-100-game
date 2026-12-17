extends StaticBody2D


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	if DayNight.isDay:
		$Spikes.visible = false
		$Spikes/Area2D.monitorable = false
		$Spikes/Area2D2.monitorable = false
	elif DayNight.isDay == false:
		$Spikes.visible = true
		$Spikes/Area2D.monitorable = true
		$Spikes/Area2D2.monitorable = true
