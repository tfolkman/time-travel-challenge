# ============================================================================
# BASE LEVEL - Shared Logic for All Levels!
# ============================================================================
# This script contains code that EVERY level needs:
# - Displaying the UI (score, facts collected)
# - Showing fact popups when collected
# - Running the quiz when all facts are gathered
# - Win/lose logic
#
# LEARNING POINT: This is a "base class". Level 1 and Level 2 will
# "extend" this script to inherit all its functionality!
# This follows the DRY principle: Don't Repeat Yourself!
# ============================================================================

extends Node2D


# ============================================================================
# NODE REFERENCES - Quick Access to UI Elements
# ============================================================================
# @onready means these are set when the scene is ready
# It's like _ready() but for single variables

@onready var score_label: Label = $UI/TopBar/ScoreLabel
@onready var facts_label: Label = $UI/TopBar/FactsLabel
@onready var era_label: Label = $UI/TopBar/EraLabel
@onready var fact_popup: Control = $UI/FactPopup
@onready var fact_title: Label = $UI/FactPopup/Panel/VBox/FactTitle
@onready var fact_content: Label = $UI/FactPopup/Panel/VBox/FactContent
@onready var quiz_popup: Control = $UI/QuizPopup
@onready var player: CharacterBody2D = $Player


# ============================================================================
# LEVEL DATA
# ============================================================================

var level_data: Dictionary = {}


# ============================================================================
# BUILT-IN FUNCTIONS
# ============================================================================

func _ready() -> void:
	# Load data for the current level
	level_data = GameManager.get_current_level_data()

	# Set up the UI
	update_ui()

	# Hide popups at start
	fact_popup.visible = false
	quiz_popup.visible = false

	# IMPORTANT: Allow popups to work while game is paused!
	# PROCESS_MODE_ALWAYS means these nodes keep working even when paused
	fact_popup.process_mode = Node.PROCESS_MODE_ALWAYS
	quiz_popup.process_mode = Node.PROCESS_MODE_ALWAYS

	# Connect popup close buttons
	$UI/FactPopup/Panel/VBox/CloseButton.pressed.connect(_on_fact_popup_closed)
	$UI/QuizPopup/Panel/VBox/SubmitButton.pressed.connect(_on_quiz_submitted)

	# Connect all fact orbs to our handler
	connect_fact_orbs()

	# Set the era label
	era_label.text = str(level_data.year) + " - " + level_data.era_name

	print("Level loaded: ", level_data.era_name)


# Called every frame
func _process(_delta: float) -> void:
	# Continuously update UI to reflect current state
	update_ui()

	# Check if player can take quiz
	if GameManager.can_take_quiz() and not quiz_popup.visible and not fact_popup.visible:
		show_quiz()


# ============================================================================
# UI FUNCTIONS
# ============================================================================

func update_ui() -> void:
	score_label.text = "Score: " + str(GameManager.score)
	facts_label.text = "Facts: " + str(GameManager.facts_collected) + "/" + str(GameManager.facts_needed_per_level)


func connect_fact_orbs() -> void:
	# Find all FactOrb nodes in the scene and connect their signals
	# get_tree().get_nodes_in_group() finds all nodes tagged with a group name
	for orb in get_tree().get_nodes_in_group("fact_orbs"):
		orb.fact_collected.connect(_on_fact_collected)


# ============================================================================
# FACT COLLECTION
# ============================================================================

func _on_fact_collected(fact_data: Dictionary) -> void:
	# Show the fact popup with this fact's information
	fact_title.text = "📜 " + fact_data.title
	fact_content.text = fact_data.content + "\n\n+" + str(fact_data.points) + " points!"
	fact_popup.visible = true

	# Pause the game while reading
	get_tree().paused = true

	print("Showing fact: ", fact_data.title)


func _on_fact_popup_closed() -> void:
	fact_popup.visible = false
	get_tree().paused = false


# ============================================================================
# QUIZ SYSTEM
# ============================================================================

func show_quiz() -> void:
	# Set up quiz UI with the level's quiz data
	var quiz = level_data.quiz

	$UI/QuizPopup/Panel/VBox/QuizTitle.text = "🎓 Time Travel Quiz!"
	$UI/QuizPopup/Panel/VBox/QuizQuestion.text = quiz.question

	# Set up the answer buttons
	var option_container = $UI/QuizPopup/Panel/VBox/OptionsContainer
	for i in range(option_container.get_child_count()):
		var button = option_container.get_child(i)
		if i < quiz.options.size():
			button.text = quiz.options[i]
			button.visible = true
		else:
			button.visible = false

	quiz_popup.visible = true
	get_tree().paused = true


func _on_quiz_submitted() -> void:
	# Find which option was selected
	var option_container = $UI/QuizPopup/Panel/VBox/OptionsContainer
	var selected_index = -1

	for i in range(option_container.get_child_count()):
		var button = option_container.get_child(i)
		# In Godot 4, CheckButton uses .button_pressed property
		if button is BaseButton and button.button_pressed:
			selected_index = i
			break

	if selected_index == -1:
		# No answer selected - do nothing
		print("Please select an answer!")
		return

	var quiz = level_data.quiz
	print("Selected answer: ", selected_index, " Correct answer: ", quiz.correct_answer)

	# IMPORTANT: Unpause FIRST before changing scenes
	get_tree().paused = false
	quiz_popup.visible = false

	if selected_index == quiz.correct_answer:
		# Correct answer!
		print("Correct! Advancing level...")
		GameManager.add_score(quiz.points)

		# Advance to next level or win
		GameManager.advance_level()

		if GameManager.game_won:
			print("Game won! Loading win screen...")
			get_tree().change_scene_to_file("res://scenes/ui/win_screen.tscn")
		else:
			# Load next level
			var next_level = "res://scenes/levels/level_" + str(GameManager.current_level) + ".tscn"
			print("Loading next level: ", next_level)
			get_tree().change_scene_to_file(next_level)
	else:
		# Wrong answer - show game over
		print("Wrong answer! Game over.")
		get_tree().change_scene_to_file("res://scenes/ui/game_over.tscn")


# ============================================================================
# INPUT HANDLING
# ============================================================================

func _input(event: InputEvent) -> void:
	# Press Escape to go back to menu
	if event is InputEventKey:
		if event.pressed and event.keycode == KEY_ESCAPE:
			get_tree().paused = false
			GameManager.change_scene("res://scenes/ui/main_menu.tscn")
