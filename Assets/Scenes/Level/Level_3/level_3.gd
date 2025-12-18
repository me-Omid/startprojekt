extends Node2D

func _on_hitbox_2_body_entered(body: Node2D) -> void:
	if body.name == "Player":
			Global.next_level = 4
			get_tree().change_scene_to_file("res://Assets/Scenes/Menu/Shop/shop.tscn")
