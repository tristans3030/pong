# meta-description: Base template for Node with default Godot cycle methods

extends CharacterBody2D

@export var ai: bool = false
@export var speed: float = 300.0
@export var player_number: int = 1
@export var aim_offset := 0.0
@export var aim_error_range := 100.0
@onready var ball: CharacterBody2D = get_tree().get_root().get_node("Main/Ball")
var reaction_timer := 0.0
@export var reaction_delay := 1.0
@export var pause_duration := 0.3
@export var pause_chance := 0.25
var pause_timer := 0.0

func update_ai_target() -> void:
	aim_offset = randf_range(-aim_error_range, aim_error_range)

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _physics_process(delta: float) -> void:
	if not ai:
		velocity.y = Input.get_axis(
			"player" + str(player_number) + " up",
			"player" + str(player_number) + " down"
		) * speed
	else:
		reaction_timer -= delta
		pause_timer -= delta

		if reaction_timer <= 0.0:
			if randf() < pause_chance:
				pause_timer = pause_duration
			reaction_timer = reaction_delay

		if pause_timer > 0.0:
			velocity.y = 0.0
		else:
			velocity.y = clampf((ball.position.y - position.y) / delta, -speed, speed)

	move_and_collide(Vector2(0, velocity.y * delta))
