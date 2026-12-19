extends Control

@onready var ball = get_tree().root.get_node("Main/Ball")
@onready var main = get_tree().root.get_node("Main")
@onready var resume_button = $ColorRect/MarginContainer/VBoxContainer/Resume
@onready var new_game_button = $ColorRect/MarginContainer/VBoxContainer/NewGame

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	resume_button.pressed.connect(onResumePressed)
	new_game_button.pressed.connect(onNewGamePressed)
	if Input.is_action_pressed("pause"):
		show_pause_menu()

func onResumePressed() -> void:
	hide_pause_menu()

func onNewGamePressed() -> void:
	get_tree().reload_current_scene()


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	if Input.is_action_just_pressed("pause"):
		if visible:
			hide_pause_menu()
		else:
			show_pause_menu()

func show_pause_menu() -> void:
	visible = true
	ball.paused = true
	

func hide_pause_menu() -> void:
	visible = false
	ball.paused = false
	