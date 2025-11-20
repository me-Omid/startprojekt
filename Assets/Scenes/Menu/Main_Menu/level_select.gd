extends Control


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass


func _on_level_button_1_pressed() -> void:
	get_tree().change_scene_to_file("res://Assets/Scenes/Level/Level_1/level_1.tscn")


func _on_level_button_2_pressed() -> void:
	get_tree().change_scene_to_file("res://Assets/Scenes/Level/Level_2/level_2.tscn")


func _on_level_button_3_pressed() -> void:
	get_tree().change_scene_to_file("res://Assets/Scenes/Level/Level_3/level_3.tscn")


func _on_level_button_4_pressed() -> void:
	get_tree().change_scene_to_file("res://Assets/Scenes/Level/Level_4/level_4.tscn")


func _on_level_button_5_pressed() -> void:
	get_tree().change_scene_to_file("res://Assets/Scenes/Level/Level_5/level_5.tscn")


func _on_back_button_pressed() -> void:
	get_tree().change_scene_to_file("res://Assets/Scenes/Menu/Main_Menu/main_menu.tscn")
