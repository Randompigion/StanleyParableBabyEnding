extends CharacterBody3D

func _physics_process(delta: float) -> void:
	velocity.x = -1
	move_and_slide()


func _on_red_button_movebaby() -> void:
	global_position = Vector3(2,0.5,0)


func _on_save_the_baby_youdied() -> void:
	queue_free()
