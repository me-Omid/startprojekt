extends Node2D  # Script auf Level_2

var platform_count: int = 15
var horizontal_spacing: float = 170
var vertical_spacing: float = 80
var min_y: float = 400   # untere Grenze (Boden-Nähe)
var max_y: float = 600   # obere Grenze (höchste Plattform)


func _ready():
	var platform = $platform
	var current_position = platform.position
	var direction = 0  # vorher deklarieren

	for i in range(platform_count):
		var p = platform.duplicate()
		p.position = current_position
		add_child(p)
		
		randomize()  # einmal am Anfang
		var number = randi_range(1, 2)  # gibt entweder 1 oder 2
		if number == 1:
			direction = 1
			print(direction)	
		else:
			direction = -1
			print(direction)	
		# neue Position berechnen
		current_position.x = current_position.x + horizontal_spacing
		current_position.y = current_position.y + direction * vertical_spacing


	platform.queue_free()  # Vorlage entfernen
	


func _on_level_teleporter_body_entered(body: Node2D) -> void:
		if body.name == "Player":
			Global.next_level = 3
			get_tree().change_scene_to_file("res://Assets/Scenes/Menu/Shop/Shop.tscn")
