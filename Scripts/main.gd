extends Node2D

@onready var ball = get_tree().root.get_node("Main/Ball")
@onready var menu: Control = get_tree().root.get_node("Main/Menu/MainMenu")
@onready var player1 = $Player1
@onready var player2 = $Player2
@onready var ball_start_position = ball.position
@onready var player1_start_position = player1.position
@onready var player2_start_position = player2.position
@onready var ball_start_speed = ball.speed
@onready var scoreboard = get_tree().root.get_node("Main/ScoreBoard")

func start_game() -> void:
	menu.visible = false
	ball.start_ball()

func reset_round() -> void:
	ball.position = ball_start_position
	ball.speed = ball_start_speed
	player1.position = player1_start_position
	player2.position = player2_start_position
	ball.start_ball()

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	
	if scoreboard.player1_score >= 10:
		get_tree().root.get_node("Main/GameOverMenu/GameOverMenu").game_over(1)
	elif scoreboard.player2_score >= 10:
		get_tree().root.get_node("Main/GameOverMenu/GameOverMenu").game_over(2)
