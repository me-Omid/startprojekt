extends Area2D
# Auf der Hitbox (Area2D) Script
func _ready():
	connect("body_entered", Callable(self, "_on_body_entered"))

func _on_body_entered(body):
	if body.name == "Player":  # oder body.is_in_group("Player")
		get_tree().change_scene_to_file("res://Assets/Scenes/Menu/Main_Menu/main_menu.tscn")
