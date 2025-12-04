extends Node2D


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	$Path2D


func _on_level_teleporter_body_entered(body: Node2D) -> void:
		if body.name == "Player":
			Global.next_level = 2
			get_tree().change_scene_to_file("res://Assets/Scenes/Menu/Shop/Shop.tscn")
