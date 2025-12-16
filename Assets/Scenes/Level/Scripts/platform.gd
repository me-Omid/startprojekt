extends StaticBody2D

func _on_area_2d_body_shape_entered(body_rid: RID, body: Node2D, body_shape_index: int, local_shape_index: int) -> void:
	if body.name == "Player":
		print("Player auf Platform")
		await get_tree().create_timer(1.0).timeout 
		$".".queue_free() 

func _on_timer_timeout() -> void:
	pass # Replace with function body.
