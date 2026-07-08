extends MeshInstance3D

func _ready() -> void:
	visible = true


func _on_timer_timeout() -> void:
	visible = false
