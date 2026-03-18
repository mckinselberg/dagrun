# goal.gd
# This script tells the main scene that the player reached the finish.

extends Area2D


# Connect the overlap signal when the goal is ready.
func _ready() -> void:
	# A signal lets this goal react when a body enters it.
	body_entered.connect(_on_body_entered)


# This runs when something enters the goal area.
func _on_body_entered(body: Node) -> void:
	# We only care about the player reaching the finish.
	if body.name != "Player":
		return

	# AI NOTE:
	# For a larger game, you might use a different communication pattern.
	# For a tiny teaching project, calling the current scene directly is acceptable and easier to follow.
	#
	# "current_scene" means the scene the game is actively running right now.
	# Here, that should be main.tscn.
	# Godot 4.6 is a little stricter here when warnings are treated as errors.
	# Writing the type explicitly helps the project stay easy to open and easy to edit.
	var current_scene: Node = get_tree().current_scene

	if current_scene and current_scene.has_method("win"):
		current_scene.win()
