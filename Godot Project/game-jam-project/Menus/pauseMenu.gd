extends Control

@export var enabled: bool = true
var first = true

func _start() -> void:
	if first:
		visible = true
		$CanvasLayer.visible = true
		$CanvasLayer/Controls.visible = true
		$CanvasLayer/Controls/HBoxContainer/Keyboard/CloseControls.grab_focus()
		$CanvasLayer/Settings.visible = false
		$CanvasLayer/VBoxContainer.visible = false
		await get_tree().create_timer(0.8, true, false, true).timeout
		get_tree().paused = true

func _input(_event: InputEvent) -> void:
	if Input.is_action_just_pressed("Pause") and enabled == true and get_tree().paused == false:
		$CanvasLayer.visible = true
		$CanvasLayer/ColorRect.visible = true
		get_tree().paused = true
	elif Input.is_action_just_pressed("Pause") and enabled == true and get_tree().paused == true:
		$CanvasLayer.visible = false
		get_tree().paused = false


func _on_button_pressed() -> void:
	$CanvasLayer.visible = false
	get_tree().paused = false


func _on_button_2_pressed() -> void:
	$CanvasLayer/VBoxContainer.visible = false
	$CanvasLayer/Settings.visible = true
	$CanvasLayer/Settings/Menu/Resolution/ResolutionOptionButton.grab_focus()


func _on_button_3_pressed() -> void:
	$CanvasLayer/VBoxContainer.visible = false
	$CanvasLayer/Controls.visible = true
	$CanvasLayer/Controls/HBoxContainer/Keyboard/CloseControls.grab_focus()


func _on_button_4_pressed() -> void:
	get_tree().quit()


func _on_close_settings_pressed() -> void:
	$CanvasLayer/Settings.visible = false
	$CanvasLayer/VBoxContainer.visible = true
	$CanvasLayer/Controls.visible = false
	$CanvasLayer/VBoxContainer/Button.grab_focus()


func _on_canvas_layer_visibility_changed() -> void:
	$CanvasLayer/Controls.visible = false
	$CanvasLayer/Settings.visible = false
	$CanvasLayer/VBoxContainer.visible = true
	
	if visible == true:
		$CanvasLayer/VBoxContainer/Button.grab_focus()

func _on_close_controls_pressed() -> void:
	if first:
		$CanvasLayer.visible = false
		$CanvasLayer/Controls.visible = false
		$CanvasLayer/Settings.visible = false
		$CanvasLayer/VBoxContainer.visible = true
		get_tree().paused = false
	else:
		$CanvasLayer/Controls.visible = false
		$CanvasLayer/Settings.visible = false
		$CanvasLayer/VBoxContainer.visible = true
		$CanvasLayer/VBoxContainer/Button.grab_focus()
	first = false
