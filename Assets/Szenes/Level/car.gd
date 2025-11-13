extends Area2D

var timeActivated = 0
var velocity = 0
const maxVelocity = 12

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.
	
func _physics_process(delta: float) -> void:
	position += Vector2(velocity, 0)
	if timeActivated && timeActivated + 750 <= Time.get_ticks_msec():
		if velocity < maxVelocity:
			velocity += 0.05

func _on_body_entered(body: Node2D) -> void:
	if timeActivated == 0:
		print("Activated")
		timeActivated = Time.get_ticks_msec()
		body.free()
