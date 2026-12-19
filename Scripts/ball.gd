extends CharacterBody2D


@export var speed: float = 300.0
@export var paused: bool = true
@onready var bounce_sound = get_tree().root.get_node("Main/Ball-Bounce")
@onready var score_sound = get_tree().root.get_node("Main/Player-Score")
@onready var main = get_tree().root.get_node("Main")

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
			score_sound.play()
			await score_sound.finished
			main.reset_round()

		if collision:
			var collider = collision.get_collider()
			print("Hit: ", collider.name)
			if collider.is_in_group("players"):
				speed *= 1.01
			# Example: Bounce off the surface normal
			direction = direction.bounce(collision.get_normal())
			bounce_sound.play()

func start_ball() -> void:
	var horizontal = [-1.0, 1.0].pick_random()
	direction = Vector2(horizontal, randf_range(-0.75, 0.75)).normalized()

	await get_tree().create_timer(1.0).timeout
	paused = false
