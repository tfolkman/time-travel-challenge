# ============================================================================
# GAME MANAGER - The Brain of Our Game!
# ============================================================================
# This script is an "Autoload" (also called a Singleton). That means:
# 1. It loads automatically when the game starts
# 2. It stays in memory the ENTIRE time the game runs
# 3. ANY other script can access it using: GameManager.variable_name
#
# We use this to store things that need to persist between scenes, like:
# - The player's score
# - Which level they're on
# - Historical facts they've collected
# ============================================================================

extends Node  # This script extends Node, the most basic type in Godot


# ============================================================================
# VARIABLES - Data our game needs to remember
# ============================================================================

# The player's current score - starts at 0
var score: int = 0

# Which level the player is currently on (1 or 2)
var current_level: int = 1

# How many facts the player has collected in the current level
var facts_collected: int = 0

# Total facts needed to complete each level
var facts_needed_per_level: int = 3

# Has the player won the game?
var game_won: bool = false

# Track which facts have been collected (so we don't count duplicates)
var collected_fact_ids: Array = []


# ============================================================================
# HISTORICAL DATA - Real facts about the 1960s!
# ============================================================================
# This is a Dictionary - it stores data with labels (keys) that point to values
# Think of it like a real dictionary: you look up a word (key) to find its definition (value)

var historical_facts: Dictionary = {
	# Level 1: 1963 - The Year of Change
	"level_1": {
		"year": 1963,
		"era_name": "The Civil Rights Movement",
		"description": "A pivotal year in American history when people fought for equal rights.",
		"facts": [
			{
				"id": "mlk_speech",
				"title": "I Have a Dream",
				"content": "On August 28, 1963, Dr. Martin Luther King Jr. delivered his famous 'I Have a Dream' speech to over 250,000 people at the March on Washington.",
				"points": 100
			},
			{
				"id": "jfk",
				"title": "President Kennedy",
				"content": "John F. Kennedy was the 35th President of the United States. He inspired Americans with his famous words: 'Ask not what your country can do for you – ask what you can do for your country.'",
				"points": 100
			},
			{
				"id": "space_race",
				"title": "The Space Race Begins",
				"content": "In 1963, the USA and Soviet Union were racing to explore space. President Kennedy promised America would land on the Moon before 1970!",
				"points": 100
			}
		],
		"quiz": {
			"question": "Who delivered the 'I Have a Dream' speech in 1963?",
			"options": ["George Washington", "Martin Luther King Jr.", "Abraham Lincoln", "John F. Kennedy"],
			"correct_answer": 1,  # Index of correct option (0-based, so 1 = second option)
			"points": 200
		}
	},

	# Level 2: 1969 - One Giant Leap
	"level_2": {
		"year": 1969,
		"era_name": "The Moon Landing",
		"description": "The year humanity first set foot on another world!",
		"facts": [
			{
				"id": "apollo11",
				"title": "Apollo 11 Mission",
				"content": "On July 20, 1969, Apollo 11 astronauts Neil Armstrong and Buzz Aldrin became the first humans to walk on the Moon!",
				"points": 100
			},
			{
				"id": "armstrong_words",
				"title": "Famous First Words",
				"content": "When Neil Armstrong stepped onto the Moon, he said: 'That's one small step for man, one giant leap for mankind.' Over 600 million people watched on TV!",
				"points": 100
			},
			{
				"id": "woodstock",
				"title": "Woodstock Festival",
				"content": "In August 1969, over 400,000 people gathered at a farm in New York for the Woodstock music festival - one of the biggest concerts in history!",
				"points": 100
			}
		],
		"quiz": {
			"question": "Who was the first person to walk on the Moon?",
			"options": ["Buzz Aldrin", "John Glenn", "Neil Armstrong", "Yuri Gagarin"],
			"correct_answer": 2,  # Neil Armstrong
			"points": 200
		}
	}
}


# ============================================================================
# FUNCTIONS - Actions our game can perform
# ============================================================================

# Called when the game first starts (Godot calls this automatically)
func _ready() -> void:
	# Print a message to the console so we know it loaded
	print("GameManager loaded! Ready to travel through time!")


# Reset all game data - useful when starting a new game
func reset_game() -> void:
	score = 0
	current_level = 1
	facts_collected = 0
	game_won = false
	collected_fact_ids.clear()  # .clear() empties an array
	print("Game reset! Starting fresh.")


# Add points to the player's score
func add_score(points: int) -> void:
	score += points  # += means "add to current value"
	print("Score updated! New score: ", score)


# Record that a fact was collected
func collect_fact(fact_id: String) -> bool:
	# Check if we already collected this fact
	if fact_id in collected_fact_ids:
		print("Already collected this fact!")
		return false  # Return false means "nothing happened"

	# Add the fact to our collection
	collected_fact_ids.append(fact_id)
	facts_collected += 1
	print("Fact collected! Total: ", facts_collected, "/", facts_needed_per_level)
	return true  # Return true means "success!"


# Check if the player has collected enough facts to take the quiz
func can_take_quiz() -> bool:
	return facts_collected >= facts_needed_per_level


# Move to the next level
func advance_level() -> void:
	if current_level < 2:
		current_level += 1
		facts_collected = 0
		collected_fact_ids.clear()
		print("Advanced to Level ", current_level, "!")
	else:
		# Player has completed all levels!
		game_won = true
		print("Congratulations! You've won the game!")


# Get the data for the current level
func get_current_level_data() -> Dictionary:
	var level_key = "level_" + str(current_level)  # Creates "level_1" or "level_2"
	return historical_facts[level_key]


# Change to a different scene (like going from menu to game)
func change_scene(scene_path: String) -> void:
	# get_tree() gives us access to the SceneTree, which manages all scenes
	# change_scene_to_file() loads and switches to a new scene
	get_tree().change_scene_to_file(scene_path)
