extends CharacterBody2D

const JUMP_VELOCITY = -430.0
const JUMP_INTERVAL = 1.2
const GRAVITY = 1000.0  # eigene Gravitation

@onready var player_animation: AnimatedSprite2D = $animation

var jump_timer = 0.0
var on_floor_last_frame = true

func _physics_process(delta: float) -> void:
	jump_timer += delta

	# Gravitation
	if not is_on_floor():
		velocity.y += GRAVITY * delta

	# Automatischer Sprung
	if is_on_floor() and jump_timer >= JUMP_INTERVAL:
		velocity.y = JUMP_VELOCITY
		if player_animation.animation != "Jumping":
			player_animation.play("Jumping")
		jump_timer = 0.0

	# Horizontal stehen bleiben
	velocity.x = 0

	# Bewegung ausführen
	move_and_slide()

	# Animation beim Landen NACH move_and_slide prüfen
	if is_on_floor() and not on_floor_last_frame:
		player_animation.play("Standing")

	# Bodenstatus merken für nächstes Frame
	on_floor_last_frame = is_on_floor()
