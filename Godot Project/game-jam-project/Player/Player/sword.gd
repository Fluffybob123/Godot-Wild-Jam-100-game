extends Node2D




func _on_Left_entered(_area: Area2D) -> void:
	FreezeFrame.freeze_frame(0.2, 0.05)
	$"../SFX/Hit".start()
	$"..".velocity.x = 600
func _on_Right_entered(_area: Area2D) -> void:
	FreezeFrame.freeze_frame(0.2, 0.05)
	$"../SFX/Hit".start()
	$"..".velocity.x = -600
func _on_up_entered(_area: Area2D) -> void:
	FreezeFrame.freeze_frame(0.2, 0.05)
	$"../SFX/Hit".start()
	$"..".velocity.y = 50
func _on_UpLeft_entered(_area: Area2D) -> void:
	FreezeFrame.freeze_frame(0.2, 0.05)
	$"..".velocity.x = 600
func _on_UpRight_entered(_area: Area2D) -> void:
	FreezeFrame.freeze_frame(0.2, 0.05)
	$"..".velocity.x = 600
func _on_Down_entered(_area: Area2D) -> void:
	FreezeFrame.freeze_frame(0.2, 0.05)
	$"../SFX/Hit".start()
	$"..".velocity.y = -500
func _on_DownLeft_entered(_area: Area2D) -> void:
	FreezeFrame.freeze_frame(0.2, 0.05)
	$"..".velocity.y = -300
	$"..".velocity.x = 500
func _on_DownRight_entered(_area: Area2D) -> void:
	FreezeFrame.freeze_frame(0.2, 0.05)
	$"..".velocity.y = -300
	$"..".velocity.x = -500


func _on_Down_body_entered(_body: Node2D) -> void:
	FreezeFrame.freeze_frame(0.2, 0.05)
	$"..".velocity.y = -500
