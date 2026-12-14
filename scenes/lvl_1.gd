extends Node2D

var end_screen = preload("res://scenes/end_screen.tscn")
func _on_area_2d_body_entered(body: Node2D) -> void:
	if body.is_in_group("player"):
		if body.slammed == true or Input.is_action_pressed("slam"):
			$StaticBody2D.queue_free()


func _on_win_body_entered(body: Node2D) -> void:
	if body.is_in_group("player"):
		get_tree().change_scene_to_file("res://scenes/end_screen.tscn")


func _on_double_jump_body_entered(body: Node2D) -> void:
	if body.is_in_group("player"):
		Engine.time_scale = 0.5
		$jump_label.text = "press w to jump press it again in the air to double jump"
		


func _on_double_jump_body_exited(body: Node2D) -> void:
		if body.is_in_group("player"):
			Engine.time_scale = 1
			$jump_label.text = " "


func _on_void_body_entered(body: Node2D) -> void:
	if body.is_in_group("player"):
		get_tree().reload_current_scene()

func _on_slam_body_entered(body: Node2D) -> void:
		if body.is_in_group("player"):
			$"slam/slam label".text = "the way is blocked press s to slam on the button and clear the way"
