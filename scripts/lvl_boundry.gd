extends Camera2D
var flow_condition = 3
var flow_count = 0
var inflow = false
var death_count = 0
var last_death = 0
var player = null

signal flowing
func _process(delta: float) -> void:
	if last_death < 3 and death_count <= 3 and flow_count == 3:
		player = get_parent().get_node("player")
		inflow = true
		emit_signal("flowing")
		flow_count = 0
		return
		
func _on_area_2d_body_entered(body: Node2D) -> void:
	if body.is_in_group("player"):
		if !inflow:
			flow_count += 1
		position.x += 1620
			
