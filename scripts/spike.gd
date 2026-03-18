# spike.gd
# This script turns a simple Area2D into a hazard that restarts the level when the player touches it.

extends Area2D


# This runs once when the spike enters the scene tree.
# We connect a signal here instead of using the editor connection panel so the behavior stays visible in code.
func _ready() -> void:
	# A signal is Godot's way of saying "tell me when this event happens."
	# body_entered fires when a PhysicsBody2D overlaps this Area2D.
	body_entered.connect(_on_body_entered)


# This function runs when something touches the spike.
func _on_body_entered(body: Node) -> void:
	# We only want to affect the player.
	# Checking for die() keeps the scene flexible and still very readable.
	if body.name == "Player" and body.has_method("die"):
		body.die()
