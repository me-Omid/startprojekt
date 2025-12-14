extends CollisionShape2D

func _ready():
		pass

func _on_body_entered(body):
	if body.name == "Player":  # oder body.is_in_group("Player")
			$"../ending".play()
			
			
