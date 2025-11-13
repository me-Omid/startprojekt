extends Path2D

@export var speed: float = 60.0

@onready var follower: PathFollow2D = $PathFollow2D

func _ready():
	follower.progress = 0.0  # statt offset

func _process(delta: float) -> void:
	follower.progress += speed * delta
	# Optional: wenn Ende erreicht
	var length: float = curve.get_baked_length()
	if follower.progress > length:
		follower.progress = length
