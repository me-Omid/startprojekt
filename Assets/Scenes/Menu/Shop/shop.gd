extends Control

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass


func _on_btn_buy_jump_pressed() -> void:
	print("Bought Jump")


func _on_btn_buy_life_pressed() -> void:
	pass # Replace with function body.


func _on_btn_exit_pressed() -> void:
	if FileAccess.file_exists("res://Assets/Scenes/Level/Level_{id}/Level_{id}.tscn".format({"id": str(Global.next_level)})):
		get_tree().change_scene_to_file("res://Assets/Scenes/Level/Level_{id}/Level_{id}.tscn".format({"id": str(Global.next_level)}))
	else:
		get_tree().change_scene_to_file("res://Assets/Scenes/Level/Level_{id}/level_{id}.tscn".format({"id": str(Global.next_level)}))
	
