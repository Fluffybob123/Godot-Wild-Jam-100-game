extends VBoxContainer


# Called when the node enters the scene tree for the first time.
func _process(_delta: float) -> void:
	$Label.set_text("Sound FX %s%%" % int($HSlider.value))



func _on_h_slider_drag_ended(_value_changed: bool) -> void:
	AudioServer.set_bus_volume_linear(2, $HSlider.value / 100)
