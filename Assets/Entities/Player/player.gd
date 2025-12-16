extends CharacterBody2D

const SPEED = 200.0
const JUMP_VELOCITY = -430.0
var double_jump = 1
var is_player_alive = true

@onready var player_animation: AnimatedSprite2D = $AnimatedSprite2D

var start_position: Vector2

func _ready() -> void:
	start_position = global_position
	Global.start_position = global_position
	$start_music.play()
	

func _physics_process(delta: float) -> void:
	if (get_node("Camera2D/Hud")):
		get_node("Camera2D/Hud/Lifes").text = "LIFES: " + str(Global.lifes)
		get_node("Camera2D/Hud/Jumps").text = "DOUBLE JUMP: " + str(Global.double_jumps) + "+" + str(double_jump)
		get_node("Camera2D/Hud/Coins").text = "COINS: " + str(Global.coins)
	
	# Gravitation
	if not is_on_floor():
		velocity += get_gravity() * delta

	# Springen
	if Input.is_action_just_pressed("ui_accept") and is_on_floor():
		velocity.y = JUMP_VELOCITY
	if Input.is_action_just_pressed("ui_accept") and is_on_floor() == false and double_jump > 0:
		velocity.y = JUMP_VELOCITY
		double_jump = 0

	# Bewegung links/rechts
	var direction := Input.get_axis("ui_left", "ui_right")
	if direction:
		velocity.x = direction * SPEED
	else:
		velocity.x = move_toward(velocity.x, 0, SPEED)

	# Bewegung + Kollision
	move_and_slide()

	# Kollisionen prüfen
	for i in range(get_slide_collision_count()):
		var col = get_slide_collision(i)
		if col.get_collider().name == "ending":
			$start_music.stop()
			if $ending.playing:
				print("Ending-Sound läuft gerade")
			else:
				$ending.play()
		if col.get_collider().name == "Spike" or col.get_collider().name =="icy_atmosphere" or col.get_collider().name =="lava":
			$death.play()
			is_player_alive = true
			double_jump = 1
			if Global.lifes > 0:
				#global_position = start_position
				get_tree().change_scene_to_file("res://Assets/Scenes/Menu/Main_Menu/level_select.tscn")
				Global.lifes -= 1
				break
			else:
				Global.coins = 0
				Global.double_jumps = 0
				Global.lifes = 20
				get_tree().change_scene_to_file("res://Assets/Scenes/Menu/Main_Menu/level_select.tscn")
			
			if $ending.playing:
				$ending.stop()
				$start_music.play()
				get_tree().change_scene_to_file("res://Assets/Scenes/Menu/Main_Menu/level_select.tscn")
				
	if direction != 0:
		player_animation.flip_h = direction < 0
	# Animation setzen
	if not is_on_floor():
		player_animation.animation = "Jump"
	elif velocity.x != 0:
		player_animation.animation = "Running"
	else:
		player_animation.animation = "Standing"
