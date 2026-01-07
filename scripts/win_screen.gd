# ============================================================================
# WIN SCREEN - Victory Celebration!
# ============================================================================
# This screen shows when the player successfully completes all levels.
# It displays their final score and lets them play again or return to menu.
#
# LEARNING POINT: Notice how simple this script is? That's good design!
# Each screen should focus on one thing. Complex logic belongs in GameManager.
# ============================================================================

extends Control


func _ready() -> void:
	# Display the final score from GameManager
	$VBoxContainer/FinalScore.text = "Final Score: " + str(GameManager.score)

	# Connect button signals
	$VBoxContainer/PlayAgainButton.pressed.connect(_on_play_again)
	$VBoxContainer/MenuButton.pressed.connect(_on_menu)

	print("Victory! Final score: ", GameManager.score)


func _on_play_again() -> void:
	# Reset everything and start fresh
	GameManager.reset_game()
	GameManager.change_scene("res://scenes/levels/level_1.tscn")


func _on_menu() -> void:
	GameManager.change_scene("res://scenes/ui/main_menu.tscn")


# Also handle keyboard input
func _input(event: InputEvent) -> void:
	if event.is_action_pressed("interact"):
		_on_play_again()
