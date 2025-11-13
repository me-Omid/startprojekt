extends Area2D
# Auf der Hitbox (Area2D) Script
func _ready():
	connect("body_entered", Callable(self, "_on_body_entered"))

func _on_body_entered(body):
	if body.name == "Player":  # oder body.is_in_group("Player")
		body.global_position = body.start_position  # zurücksetzen
		body.double_jump = 1
		get_tree().change_scene_to_file("res://Assets/Szenes/MENU/main_menu (1).tscn")
