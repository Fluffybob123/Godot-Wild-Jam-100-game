extends Label


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	if DayNight.isDay:
		text = "The Sun"
	elif DayNight.isDay == false:
		text = "The Moon"
