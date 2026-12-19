extends Node


@export var isDay: bool = false
signal timeChange

func set_day():
	isDay = true
	emit_signal("timeChange")

func set_night():
	isDay = false
	emit_signal("timeChange")
