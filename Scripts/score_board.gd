extends CanvasLayer

@export var player1_score = 0
@export var player2_score = 0

@onready var player1_label = get_node("Control/HBoxContainer/Player1")
@onready var player2_label = get_node("Control/HBoxContainer/Player2")


func increment_score(player: int) -> void:
	if player == 1:
		player1_score += 1
	elif player == 2:
		player2_score += 1
	update_labels()
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.


func update_labels() -> void:
	player1_label.text = str(player1_score)
	player2_label.text = str(player2_score)

func _process(delta: float) -> void:
	update_labels()
