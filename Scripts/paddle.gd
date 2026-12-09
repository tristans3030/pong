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
func _process(delta: float) -> void:
	if not ai:
		if Input.is_action_pressed("player" + str(player_number) + " up"):
			# Move as long as the key/button is pressed.
			position.y -= speed * delta
		if Input.is_action_pressed("player" + str(player_number) + " down"):
			# Move as long as the key/button is pressed.
			position.y += speed * delta

		move_and_slide()
	else:
		if ball.position.y < position.y:
			position.y -= speed * delta
		elif ball.position.y > position.y:
			position.y += speed * delta
		
		move_and_slide()
		
