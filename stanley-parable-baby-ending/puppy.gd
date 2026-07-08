extends CharacterBody3D
var canmove:= false

func _physics_process(delta: float) -> void:
	if canmove == true:
		velocity.y = -1.5
		move_and_slide()
	else:
		global_position = Vector3(0.1,5,0)

func _on_blue_button_movepuppy() -> void:
	global_position = Vector3(0.1,2.4,0)


func _on_timer_timeout() -> void:
	print("DONE!")
	canmove = true


func _on_save_the_baby_youdied() -> void:
	queue_free()
