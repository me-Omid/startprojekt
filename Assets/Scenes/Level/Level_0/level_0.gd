extends Node2D


func _on_level_teleporter_body_entered(body: Node2D) -> void:
	if body.name == "Player":
		Global.next_level = 1
		get_tree().change_scene_to_file("res://Assets/Scenes/Menu/Shop/Shop.tscn")
