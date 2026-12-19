extends Control

@export var enabled: bool = true


func _ready() -> void:
	$CanvasLayer/Controls.visible = false
	$CanvasLayer/Settings.visible = false
	$CanvasLayer/VBoxContainer.visible = true

func _input(_event: InputEvent) -> void:
	if Input.is_action_just_pressed("Pause") and enabled == true and get_tree().paused == false:
		$CanvasLayer.visible = true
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


func _on_button_3_pressed() -> void:
	$CanvasLayer/VBoxContainer.visible = false
	$CanvasLayer/Controls.visible = false



func _on_button_4_pressed() -> void:
	get_tree().quit()


func _on_close_settings_pressed() -> void:
	$CanvasLayer/Settings.visible = false
	$CanvasLayer/VBoxContainer.visible = true


func _on_canvas_layer_visibility_changed() -> void:
	$CanvasLayer/Controls.visible = false
	$CanvasLayer/Settings.visible = false
	$CanvasLayer/VBoxContainer.visible = true
	
	if visible == true:
		$CanvasLayer/VBoxContainer/Button.grab_focus()
