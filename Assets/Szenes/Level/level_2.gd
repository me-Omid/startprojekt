extends Node2D  # Script auf Level_2

var platform_count: int = 16
var horizontal_spacing: float = 170
var vertical_spacing: float = 80
var min_y: float = 400   # untere Grenze (Boden-Nähe)
var max_y: float = 600   # obere Grenze (höchste Plattform)


func _ready():
	randomize()
	var platform = $platform
	var current_position = platform.position
	var direction = 1  # 1 = hoch, -1 = runter

	for i in range(platform_count):
		var p = platform.duplicate()
		p.position = current_position
		add_child(p)

		# neue Position berechnen
		current_position.x += horizontal_spacing
		current_position.y += direction * vertical_spacing

		# prüfen, ob Grenzen überschritten wurden
		if current_position.y > max_y:
			current_position.y = max_y
			direction = -1  # umdrehen nach unten
		elif current_position.y < min_y:
			current_position.y = min_y
			direction = 1   # umdrehen nach oben

	platform.queue_free()  # Vorlage entfernen
