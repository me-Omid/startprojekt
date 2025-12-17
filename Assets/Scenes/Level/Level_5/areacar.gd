extends Area2D

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass
	



func _on_body_shape_entered(body_rid: RID, body: Node2D, body_shape_index: int, local_shape_index: int) -> void:
	if body.name == "Player":
		$"../../nofuel".show()
		$"../../Bandolero".play()

		
		
		var ending_music = body.get_node("ending")
		var start_music = body.get_node("start_music")
		if ending_music:
			ending_music.stream_paused = true   # pausieren
		if start_music:
			start_music.stream_paused = true   # pausieren
		


func _on_body_exited(body: Node2D) -> void:
	if body.name == "Player":
		$"../../nofuel".hide()
		$"../../Bandolero".stop()
		var ending_music = body.get_node("ending")
		var start_music = body.get_node("start_music")
		if ending_music:
			ending_music.stream_paused = false   # abspielen
		if start_music:
			start_music.stream_paused = true   # pausiert lassen
		
