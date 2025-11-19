extends Area2D


func _on_body_entered(body: Node2D) -> void:
	if body.name == "Player":
		Global.coins += 1
		print("Coins: " + str(Global.coins))
		queue_free()
