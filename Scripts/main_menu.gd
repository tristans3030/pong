extends Control

@onready var start_button: Button = $ColorRect/MarginContainer/VBoxContainer/Start
@onready var main = get_tree().root.get_node("Main")
@onready var player_settings: OptionButton = $ColorRect/MarginContainer/VBoxContainer/OptionButton

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	start_button.pressed.connect(_on_start_button_pressed)

func _on_start_button_pressed() -> void:
	var player_settings = player_settings.get_selected()

	if player_settings == 0:
		main.get_node("Player2").ai = true
		main.get_node("Player1").ai = false
	elif player_settings == 1:
		main.get_node("Player2").ai = false
		main.get_node("Player1").ai = false
	elif player_settings == 2:
		main.get_node("Player2").ai = true
		main.get_node("Player1").ai = true

	main.start_game()
	
# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass
