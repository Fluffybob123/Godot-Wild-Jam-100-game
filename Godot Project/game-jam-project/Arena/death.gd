extends Control





func _on_continue_pressed() -> void:
	PlayerHealth.reset()
	get_tree().reload_current_scene()


func _on_quit_pressed() -> void:
	get_tree().quit()


func _on_v_split_container_visibility_changed() -> void:
	if $CanvasLayer/VSplitContainer.visible == true:
		$CanvasLayer/VSplitContainer/VBoxContainer2/Continue.grab_focus()
		$"../Player".can_move = false
		$"../Player".can_take_dmg = false
	if DayNight.isDay:
		$"../Sun".queue_free()
	elif DayNight.isDay == false:
		$"../moon".queue_free()
