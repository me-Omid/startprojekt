extends Control


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass


func _on_btn_tutorial_pressed() -> void:
	get_tree().change_scene_to_file("res://Assets/Scenes/Level/Level_0/level_0.tscn")


func _on_btn_start_pressed() -> void:
	get_tree().change_scene_to_file("res://Assets/Scenes/Level/Level_1/level_1.tscn")


func _on_btn_level_pressed() -> void:
	get_tree().change_scene_to_file("res://Assets/Scenes/Menu/Main_Menu/level_select.tscn")


func _on_btn_team_pressed() -> void:
	get_tree().change_scene_to_file("res://Assets/Scenes/Menu/Dev_Team/Dev_Team.tscn")


func _on_btn_exit_pressed() -> void:
	get_tree().quit()
