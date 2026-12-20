# meta-description: Base template for Node with default Godot cycle methods

extends CharacterBody2D

@export var ai: bool = false
@export var speed: float = 300.0
@export var player_number: int = 1
@onready var ball: CharacterBody2D = get_tree().get_root().get_node("Main/Ball")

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
		velocity.y = clampf((ball.position.y - position.y) / delta, -speed, speed)

	move_and_collide(Vector2(0, velocity.y * delta))
		
