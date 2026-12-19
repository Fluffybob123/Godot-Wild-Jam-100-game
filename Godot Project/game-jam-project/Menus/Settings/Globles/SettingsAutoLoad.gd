extends Node

var resolution: Vector2
var window_mode: int
#var vsync: bool

func resolution_changed(new_resolution: Vector2) -> void:
	resolution = new_resolution
	DisplayServer.window_set_size(resolution)
	setting_changed()

func window_mode_changed(Id: int) -> void:
	window_mode = Id
	if Id == 0:
		DisplayServer.window_set_mode(DisplayServer.WINDOW_MODE_WINDOWED)
	elif Id == 1:
		DisplayServer.window_set_mode(DisplayServer.WINDOW_MODE_FULLSCREEN)
	setting_changed()

#func vsync_changed(on: bool) -> void:
#	vsync = on
#	if on:
#		DisplayServer.window_set_vsync_mode(DisplayServer.VSYNC_ENABLED)
#	else:
#		DisplayServer.window_set_vsync_mode(DisplayServer.VSYNC_DISABLED) 
#	setting_changed()

#Config File Don't change unless adding new settings
func setting_changed():
	#saves config
	var config = ConfigFile.new()
	
	config.set_value("resolution", "resolution", resolution)
	config.set_value("window_mode", "window_mode", window_mode)
	#config.set_value("vsync", "vsync", vsync)
	
	config.save("user://Settings.cfg")
func _ready() -> void:
	#Loads Config on startup
	var config = ConfigFile.new()
	var err = config.load("user://Settings.cfg")
	
	if err != OK:
		return
	
	resolution = config.get_value("resolution", "resolution")
	window_mode = config.get_value("window_mode", "window_mode")
	#vsync = config.get_value("vsync", "vsync")
	
	resolution_changed(resolution)
	window_mode_changed(window_mode)
	#vsync_changed(vsync)
