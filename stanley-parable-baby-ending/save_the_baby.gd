extends Node3D
signal youdied
func _ready() -> void:
	$%WinScreen.visible = false

func _on_kill_box_body_entered(body: Node3D) -> void:
	%Narrator.stop()
	youdied.emit()
	$Babydied.play()
	await $Babydied.finished
	get_tree().paused = true
	


func _on_win_timer_timeout() -> void:
	$%WinScreen.visible = true
	get_tree().paused = true
