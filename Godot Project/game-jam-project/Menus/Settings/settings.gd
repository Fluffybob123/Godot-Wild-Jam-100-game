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
func _on_vsync_toggled(toggled_on: bool) -> void:
	Settings.vsync_changed(toggled_on)
