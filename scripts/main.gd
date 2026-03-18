# main.gd
# This script manages the level, the score label, the camera follow, and the simple win state.

extends Node2D


# SAFE TO EDIT:
# This offset keeps the camera a little ahead of the player so the goal is easier to see.
const CAMERA_X_OFFSET := 280.0

# SAFE TO EDIT:
# This keeps the camera height steady instead of bouncing up and down with the jump.
const CAMERA_Y_POSITION := 360.0


# These direct node paths are beginner-friendly because they make scene relationships obvious.
@onready var player: CharacterBody2D = $Player
@onready var camera: Camera2D = $Camera2D
@onready var score_label: Label = $CanvasLayer/ScoreLabel
@onready var message_label: Label = $CanvasLayer/MessageLabel

# We remember the player's starting X position so score can measure forward progress.
var start_x: float = 0.0

# This stores the visible score as a whole number.
var score: int = 0

# This flag stops win logic from running more than once.
var has_won: bool = false


# This runs once when the level starts.
func _ready() -> void:
	# If the game was paused in a previous scene, we make sure play resumes here.
	get_tree().paused = false

	start_x = player.global_position.x
	score_label.text = "Score: 0"
	message_label.text = ""


# This runs every rendered frame.
# We use it for UI and camera updates because those do not need the physics loop.
func _process(delta: float) -> void:
	# "delta" is the time since the last frame.
	# We do not need it for the score math here, but it is included because Godot passes it in.
	if has_won:
		return

	update_score()
	update_camera()


# This keeps the score based on how far the player has moved to the right.
func update_score() -> void:
	# max(0.0, ...) prevents negative score if the player is ever moved backward.
	# Godot 4.6 prefers an explicit type here.
	# That keeps this value clearly treated as a number instead of a more generic Variant.
	var distance_traveled: float = max(0.0, player.global_position.x - start_x)

	# BEGINNER TWEAK:
	# Dividing by 10 slows down how quickly the number grows.
	score = int(distance_traveled / 10.0)
	score_label.text = "Score: %d" % score


# This gives the level a simple follow camera without extra systems.
func update_camera() -> void:
	camera.global_position.x = player.global_position.x + CAMERA_X_OFFSET
	camera.global_position.y = CAMERA_Y_POSITION


# This is called by goal.gd when the player reaches the finish.
func win() -> void:
	# We guard against double-calls in case the player overlaps the goal for more than one frame.
	if has_won:
		return

	has_won = true
	update_score()

	# SAFE TO EDIT:
	# This is a friendly place to change the win text.
	message_label.text = "You win! Final score: %d. Press Play on the title screen to try again." % score

	# "paused" stops most node processing in the scene tree.
	# That freezes movement, which is an easy way to end the run cleanly.
	get_tree().paused = true
