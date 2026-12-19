extends Control

@onready var new_game_button = $ColorRect/MarginContainer/VBoxContainer/NewGame
@onready var ball = get_tree().root.get_node("Main/Ball")

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	new_game_button.pressed.connect(onNewGamePressed)

func onNewGamePressed() -> void:
	get_tree().reload_current_scene()


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass

func game_over(player: int) -> void:
	visible = true
	ball.paused = true
	$ColorRect/MarginContainer/VBoxContainer/Text.text = "Player %d Wins!" % player
