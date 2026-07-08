extends Node3D
signal movebaby


func _on_area_3d_body_entered(body: Node3D) -> void:
	if Input.is_action_pressed("Click"):
		%ButtonNoise.play()
		movebaby.emit()


func _on_save_the_baby_youdied() -> void:
	queue_free()
