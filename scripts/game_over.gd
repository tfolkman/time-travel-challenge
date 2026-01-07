# ============================================================================
# GAME OVER SCREEN - When the Player Loses
# ============================================================================
# This screen shows when the player answers a quiz question incorrectly.
# It encourages them to try again and learn from their mistakes!
#
# LEARNING POINT: Games should make losing feel like a learning opportunity,
# not a punishment. Notice how the message is encouraging, not discouraging.
# ============================================================================

extends Control


func _ready() -> void:
	# Display the score they achieved
	$VBoxContainer/Score.text = "Score: " + str(GameManager.score)

	# Connect button signals
	$VBoxContainer/TryAgainButton.pressed.connect(_on_try_again)
	$VBoxContainer/MenuButton.pressed.connect(_on_menu)

	print("Game over. Score was: ", GameManager.score)


func _on_try_again() -> void:
	# Reset and restart from level 1
	GameManager.reset_game()
	GameManager.change_scene("res://scenes/levels/level_1.tscn")


func _on_menu() -> void:
	GameManager.change_scene("res://scenes/ui/main_menu.tscn")


# Handle keyboard input
func _input(event: InputEvent) -> void:
	if event.is_action_pressed("interact"):
		_on_try_again()
