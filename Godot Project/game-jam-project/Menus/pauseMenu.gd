extends Control





func _on_visibility_changed() -> void:
	if visible == true:
		$VBoxContainer/Button.grab_focus()


func _on_button_pressed() -> void:
	visible = false


func _on_button_2_pressed() -> void:
	$VBoxContainer.visible = false
	$Settings.visible = true


func _on_button_3_pressed() -> void:
	$VBoxContainer.visible = false
	$Controls.visible = false



func _on_button_4_pressed() -> void:
	get_tree().quit()
