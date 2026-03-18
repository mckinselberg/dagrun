# title_screen.gd
# This script handles the small title screen and starts the level when the button is pressed.

extends Control


# Direct node access keeps the scene easy to read and easy for an AI helper to follow later.
@onready var play_button: Button = $PlayButton


# Connect the button signal when the screen is ready.
func _ready() -> void:
	# A button emits the "pressed" signal when the player clicks it or activates it with the keyboard.
	play_button.pressed.connect(_on_play_button_pressed)


# Change from the title screen to the main level.
func _on_play_button_pressed() -> void:
	# IF YOU CHANGE THIS, ALSO CHECK:
	# project.godot and README.md, because both mention the starting scene structure.
	get_tree().change_scene_to_file("res://scenes/main.tscn")
