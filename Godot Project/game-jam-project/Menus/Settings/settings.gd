extends Control

#resolution menu code
func _set_resolution(text: String) -> void:
	var values := text.split_floats("x")
	
	Settings.resolution_changed(Vector2(values[0],values[1]))
func _on_option_button_item_selected(_index: int) -> void:
	_set_resolution($Menu/Resolution/ResolutionOptionButton.text)

#Window Mode Code
func _on_fullscreen_option_button_item_selected(index: int) -> void:
	Settings.window_mode_changed(index)

#Vsync Code
#func _on_vsync_toggled(toggled_on: bool) -> void:
#	Settings.vsync_changed(toggled_on)

#Sets Buttons Values on load
func _ready() -> void:
	#sets ResolutionOptionButton text on load
	if Settings.resolution == Vector2(640, 360):
		$Menu/Resolution/ResolutionOptionButton.selected = 0
	elif Settings.resolution == Vector2(1280, 720):
		$Menu/Resolution/ResolutionOptionButton.selected = 1
	elif Settings.resolution == Vector2(1920, 1080):
		$Menu/Resolution/ResolutionOptionButton.selected = 2
	
	#sets FullscreenOptionButton text on load
	$Menu/Fullscreen/FullscreenOptionButton.selected = Settings.window_mode
	
	#Sets if Vsync button is on or off on load
	#$Menu/Vsync.button_pressed = Settings.vsync
