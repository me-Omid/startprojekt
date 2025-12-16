extends Control

const JUMP_COST = 10
const LIFE_COST = 20

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass


func _on_btn_buy_jump_pressed() -> void:
	if Global.coins >= JUMP_COST:
		Global.coins -= JUMP_COST
		Global.double_jumps += 1
	else:
		%Panel.show()


func _on_btn_buy_life_pressed() -> void:
	if Global.coins >= LIFE_COST:
		Global.coins -= LIFE_COST
		Global.lifes += 1
	else:
		%Panel.show()
		



func _on_btn_exit_pressed() -> void:
	if FileAccess.file_exists("res://Assets/Scenes/Level/Level_{id}/Level_{id}.tscn".format({"id": str(Global.next_level)})):
		get_tree().change_scene_to_file("res://Assets/Scenes/Level/Level_{id}/Level_{id}.tscn".format({"id": str(Global.next_level)}))
	else:
		get_tree().change_scene_to_file("res://Assets/Scenes/Level/Level_{id}/level_{id}.tscn".format({"id": str(Global.next_level)}))
	


func _on_button_pressed() -> void:
	%Panel.hide()
