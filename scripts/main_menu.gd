# ============================================================================
# MAIN MENU - The First Screen Players See!
# ============================================================================
# This script controls the main menu. It handles:
# - The "Start" button to begin the game
# - The "Quit" button to exit
#
# LEARNING POINT: This script "extends Control" because it's attached to
# a Control node (UI element). Scripts must extend the type they're attached to!
# ============================================================================

extends Control


# ============================================================================
# BUILT-IN FUNCTIONS - Godot calls these automatically
# ============================================================================

# _ready() is called once when this scene first loads
func _ready() -> void:
	# Reset the game state when we return to the menu
	# This ensures a fresh start each time!
	GameManager.reset_game()

	# SIGNALS: Buttons send "signals" when clicked. We need to "connect"
	# those signals to functions that handle them.
	#
	# Format: node.signal_name.connect(function_to_call)
	#
	# $NodeName is shorthand for get_node("NodeName")
	# It finds a child node with that name

	$VBoxContainer/StartButton.pressed.connect(_on_start_pressed)
	$VBoxContainer/QuitButton.pressed.connect(_on_quit_pressed)

	print("Main menu ready! Waiting for player input...")


# ============================================================================
# SIGNAL HANDLERS - Functions that respond to button clicks
# ============================================================================
# Convention: Name these functions _on_[NodeName]_[signal_name]
# The underscore at the start means "this is a private/internal function"

func _on_start_pressed() -> void:
	print("Start button pressed! Loading Level 1...")

	# Change to the game level scene
	# GameManager is our autoload, so we can call its functions from anywhere!
	GameManager.change_scene("res://scenes/levels/level_1.tscn")


func _on_quit_pressed() -> void:
	print("Quit button pressed. Goodbye!")

	# get_tree().quit() closes the game
	get_tree().quit()


# ============================================================================
# BONUS: Handle keyboard input too!
# ============================================================================
# _input() is called whenever the player presses any key or clicks

func _input(event: InputEvent) -> void:
	# Check if the player pressed Enter/Return key
	if event.is_action_pressed("interact"):
		_on_start_pressed()

	# Check if player pressed Escape to quit
	if event is InputEventKey:
		if event.pressed and event.keycode == KEY_ESCAPE:
			_on_quit_pressed()
