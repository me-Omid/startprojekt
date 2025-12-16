extends Node2D  # Script auf Level_4

var platform_count: int = 22
var horizontal_spacing: float = 170
var vertical_spacing: float = 80
var min_y: float = 400   
var max_y: float = 600   

func _ready() -> void:
	generate_platforms()
	
func generate_platforms():
	for p in get_tree().get_nodes_in_group("platforms"):
		p.free()
		
	var lp = load("res://Assets/Entities/Platform/Platform.tscn")
	var platform = lp.instantiate()
	var current_position = platform.position
	var direction = -1

	for i in range(platform_count):
		var p = platform.duplicate()
		p.position = current_position
		p.add_to_group("platforms")
		add_child(p)
		
		if direction == 1:
			direction = -1	
		else:
			direction = 1	

		current_position.x = current_position.x + horizontal_spacing
		current_position.y = current_position.y + direction * vertical_spacing

func _on_area_2d_body_entered(body: Node2D) -> void:
		if body.name == "Player":
			Global.next_level = 5
			get_tree().change_scene_to_file("res://Assets/Scenes/Menu/Shop/Shop.tscn")
			


func _on_player_died() -> void:
	generate_platforms()
