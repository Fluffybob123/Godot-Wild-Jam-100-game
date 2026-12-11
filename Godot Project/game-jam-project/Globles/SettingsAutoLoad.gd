extends Node


func resolution_changed(new_resolution: Vector2) -> void:
	DisplayServer.window_set_size(new_resolution)

func window_mode_changed(Id: int) -> void:
	if Id == 0:
		DisplayServer.window_set_mode(DisplayServer.WINDOW_MODE_WINDOWED)
	elif Id == 1:
		DisplayServer.window_set_mode(DisplayServer.WINDOW_MODE_FULLSCREEN)

func vsync_changed(on: bool) -> void:
	if on:
		DisplayServer.window_set_vsync_mode(DisplayServer.VSYNC_ENABLED)
	else:
		DisplayServer.window_set_vsync_mode(DisplayServer.VSYNC_DISABLED) 
