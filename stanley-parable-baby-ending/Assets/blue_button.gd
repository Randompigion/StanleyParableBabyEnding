extends Node3D
signal movepuppy
func _ready() -> void:
	visible = false

func _on_area_3d_body_entered(body: Node3D) -> void:
	if Input.is_action_pressed("Click"):
		%ButtonNoise.play()
		movepuppy.emit()


func _on_save_the_baby_youdied() -> void:
	queue_free()


func _on_timer_timeout() -> void:
	visible = true
