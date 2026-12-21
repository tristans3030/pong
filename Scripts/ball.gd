extends CharacterBody2D


@export var speed: float = 300.0
@export var paused: bool = true
@export var speed_multiplier: float = 1.1
@export var randomness: float = 0.35
@onready var bounce_sound = get_tree().root.get_node("Main/Ball-Bounce")
@onready var score_sound = get_tree().root.get_node("Main/Player-Score")
@onready var main = get_tree().root.get_node("Main")
@onready var paddle1 = get_tree().root.get_node("Main/Player1")
@onready var paddle2 = get_tree().root.get_node("Main/Player2")
var direction: Vector2

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	paused = true


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass

func _physics_process(delta: float) -> void:
	if not paused:
		var collision = move_and_collide(direction * speed * delta)
		
		if position.x < -50 or position.x > 1200:
			paused = true
			if position.x < -50:
				main.get_node("ScoreBoard").increment_score(2)
			elif position.x > 1200:
				main.get_node("ScoreBoard").increment_score(1)
			score_sound.play()
			await score_sound.finished
			main.reset_round()

		if collision:
			if paddle2.ai or paddle1.ai:
				paddle2.update_ai_target()
				paddle1.update_ai_target()
			var collider = collision.get_collider()
			print("Hit: ", collider.name)
			if collider.is_in_group("players") and speed < 1000:
				speed *= speed_multiplier
				print("Speed increased to: ", speed)
			if collider.is_in_group("players"):
				var paddle_half_height := 61.5
				var horizontal_sign = signf(position.x - collider.position.x)
				if absf(position.x - collider.position.x) < 1.0:
					horizontal_sign = 1.0 if collider.player_number == 1 else -1.0
				if absf(collision.get_normal().y) > 0.7:
					# Escape horizontally when a paddle end pins the ball against a wall.
					direction = Vector2(horizontal_sign, 0)
				else:
					var paddle_offset = clampf(
						(position.y - collider.position.y) / paddle_half_height,
						-1.0,
						1.0
					)
					var vertical_sign = signf(direction.y)
					if vertical_sign == 0.0:
						vertical_sign = signf(paddle_offset)
						if vertical_sign == 0.0:
							vertical_sign = 1.0 if randf() < 0.5 else -1.0
					var vertical = vertical_sign * clampf(
						absf(paddle_offset) + randf_range(0.05, randomness),
						0.05,
						0.95
					)
					direction = Vector2(horizontal_sign, vertical).normalized()
					direction.x = horizontal_sign * maxf(absf(direction.x), 0.5)
					direction = direction.normalized()
			else:
				direction = direction.bounce(collision.get_normal())
			bounce_sound.play()

func start_ball() -> void:
	var horizontal = [-1.0, 1.0].pick_random()
	direction = Vector2(horizontal, randf_range(-0.75, 0.75)).normalized()

	await get_tree().create_timer(1.0).timeout
	paused = false
