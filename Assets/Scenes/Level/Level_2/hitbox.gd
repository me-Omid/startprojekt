extends CollisionShape2D
# Auf der Hitbox (Area2D) Script
var player: CharacterBody2D
func _ready():
	connect("body_entered", Callable(self, "_on_body_entered"))
	player = get_node("../../Player")  # zwei Ebenen hoch

func _on_body_entered(body):
	if body.name == "Player":  # oder body.is_in_group("Player")
			player.global_position = Global.start_position
			
		
