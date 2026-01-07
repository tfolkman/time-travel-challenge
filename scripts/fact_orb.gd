# ============================================================================
# FACT ORB - Collectible History Facts!
# ============================================================================
# These glowing orbs contain historical facts for the player to collect.
# When the player touches one:
# 1. It displays the fact
# 2. Adds points to the score
# 3. Disappears (so it can't be collected twice)
#
# LEARNING POINT: We extend Area2D because we want to DETECT collisions
# but not BLOCK movement. Use Area2D for pickups, triggers, zones!
# ============================================================================

extends Area2D


# ============================================================================
# SIGNALS - Custom Events We Can Send!
# ============================================================================
# Signals let this object notify others that something happened.
# The level scene will connect to this signal to show the fact popup.

signal fact_collected(fact_data: Dictionary)


# ============================================================================
# EXPORTED VARIABLES - Configurable in the Editor
# ============================================================================

# The unique ID of this fact (matches IDs in GameManager)
@export var fact_id: String = ""

# Display title shown under the orb
@export var display_title: String = "Historical Fact"


# ============================================================================
# INTERNAL VARIABLES
# ============================================================================

# The complete fact data (loaded from GameManager)
var fact_data: Dictionary = {}

# Orb color - we'll set this based on whether it's collected
var orb_color: Color = Color.GOLD

# Animation variables for floating effect
var hover_offset: float = 0.0
var original_y: float = 0.0


# ============================================================================
# BUILT-IN FUNCTIONS
# ============================================================================

func _ready() -> void:
	# Remember our starting Y position for the floating animation
	original_y = position.y

	# Update the label to show our title
	$Label.text = display_title

	# Connect the body_entered signal to detect when player touches us
	# Area2D sends this signal when another physics body enters it
	body_entered.connect(_on_body_entered)

	# Also handle mouse/touch clicks on the orb
	input_event.connect(_on_input_event)

	# Enable input detection for this Area2D
	input_pickable = true

	# Trigger a redraw to show our orb
	queue_redraw()


# Called every frame for animations
func _process(delta: float) -> void:
	# Create a gentle floating animation using sine wave
	# sin() returns values between -1 and 1, creating smooth oscillation
	hover_offset += delta * 2.0  # Speed of bobbing
	position.y = original_y + sin(hover_offset) * 5.0  # 5 pixels up and down


# Draw the orb visually
func _draw() -> void:
	# Outer glow (larger, semi-transparent circle)
	draw_circle(Vector2.ZERO, 35, Color(orb_color, 0.3))

	# Main orb body
	draw_circle(Vector2.ZERO, 25, orb_color)

	# Inner highlight (makes it look shiny/3D)
	draw_circle(Vector2(-8, -8), 8, Color(1, 1, 1, 0.5))


# ============================================================================
# SIGNAL HANDLERS
# ============================================================================

# Called when a physics body (like the player) enters our area
func _on_body_entered(body: Node2D) -> void:
	# Check if it's the player (by checking if it has a specific method or name)
	if body.name == "Player" or body.is_in_group("player"):
		collect()


# Called when player clicks/taps on the orb
func _on_input_event(_viewport: Node, event: InputEvent, _shape_idx: int) -> void:
	# Check for mouse click or touch
	var is_click = event is InputEventMouseButton and event.pressed
	var is_touch = event is InputEventScreenTouch and event.pressed

	if is_click or is_touch:
		collect()


# ============================================================================
# COLLECTION LOGIC
# ============================================================================

func collect() -> void:
	# Try to register this fact with GameManager
	var was_new = GameManager.collect_fact(fact_id)

	if was_new:
		# Load the fact data from GameManager
		load_fact_data()

		# Add points
		if fact_data.has("points"):
			GameManager.add_score(fact_data.points)

		# Emit our signal so the level can show the popup
		fact_collected.emit(fact_data)

		# Make a little "collected" effect then disappear
		# We'll scale down and fade out
		var tween = create_tween()

		# Tweens are great for smooth animations!
		# They change properties over time
		tween.tween_property(self, "scale", Vector2.ZERO, 0.3)
		tween.parallel().tween_property(self, "modulate:a", 0.0, 0.3)

		# When the tween finishes, remove this orb from the scene
		tween.tween_callback(queue_free)

		print("Collected fact: ", fact_id)
	else:
		print("Already collected this fact!")


# Load fact data from GameManager based on our fact_id
func load_fact_data() -> void:
	var level_data = GameManager.get_current_level_data()

	# Search through the facts array for our ID
	for fact in level_data.facts:
		if fact.id == fact_id:
			fact_data = fact
			return

	# If we get here, the fact_id wasn't found - log a warning
	push_warning("Fact ID not found: " + fact_id)


# ============================================================================
# CONFIGURATION
# ============================================================================

# Call this to set up the orb with specific fact data
func setup(id: String, title: String, color: Color = Color.GOLD) -> void:
	fact_id = id
	display_title = title
	orb_color = color
	queue_redraw()  # Redraw with new color
