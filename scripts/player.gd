# player.gd
# This script controls the player in the simplest possible auto-runner way.
# The player always runs to the right, can jump, and can restart the level by "dying".

extends CharacterBody2D


# SAFE TO EDIT:
# This number controls how fast the player runs to the right.
# Higher numbers make the game faster.
const RUN_SPEED := 260.0

# SAFE TO EDIT:
# Lower numbers here make the jump weaker.
# More negative numbers make the jump stronger because "up" is negative Y in Godot.
const JUMP_VELOCITY := -420.0

# BEGINNER TWEAK:
# We read the project gravity once so the script stays clear.
# Godot stores this in the project settings, and using it keeps our jump/fall behavior familiar.
const DEFAULT_GRAVITY := 980.0


# This runs every physics frame.
# A physics frame is the steady update loop used for movement and collisions.
# "delta" means the amount of time since the last frame, measured in seconds.
func _physics_process(delta: float) -> void:
	# We always move to the right.
	# Setting X velocity every frame keeps the runner simple and predictable.
	velocity.x = RUN_SPEED

	# Gravity pulls the player downward when they are in the air.
	# We skip this on the floor so the player does not keep sinking down.
	if not is_on_floor():
		velocity.y += DEFAULT_GRAVITY * delta

	# We only allow jumping when the player is standing on the floor.
	# is_on_floor() is a simple beginner-friendly safety check.
	#
	# We use Godot's built-in "ui_accept" action here.
	# By default, that usually means Space, Enter, or a gamepad confirm button.
	if Input.is_action_just_pressed("ui_accept") and is_on_floor():
		velocity.y = JUMP_VELOCITY

	# move_and_slide() uses the current velocity and handles wall/floor collisions for us.
	move_and_slide()


# This is called by spike.gd when the player touches a hazard.
# Reloading the current scene is a simple beginner-friendly way to restart the level.
func die() -> void:
	# AI NOTE:
	# If you change restart behavior here, also check spike.gd comments and README suggestions.
	#
	# "current scene" means the scene that is actively running right now.
	# In this small project, reloading that scene resets the level in one line.
	get_tree().reload_current_scene()
