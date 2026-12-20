extends StaticBody2D


func _ready() -> void:
	DayNight.timeChange.connect(time_change.bind())
	if DayNight.isDay == true:
		$AnimationPlayer.play("Set_Night")
	elif DayNight.isDay == false:
		$AnimationPlayer.play("Set_Day")

func time_change() -> void:
	if DayNight.isDay == true:
		$AnimationPlayer.play("Set_Night")
	elif DayNight.isDay == false:
		$AnimationPlayer.play("Set_Day")
