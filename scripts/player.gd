# ============================================================================
# PLAYER CONTROLLER - How the Time Traveler Moves!
# ============================================================================
# This script handles:
# - Keyboard movement (WASD or Arrow Keys)
# - Touch/mouse movement (click where you want to go)
# - Keeping the player inside the screen boundaries
#
# LEARNING POINT: We extend CharacterBody2D because it's perfect for
# characters that move around. It has built-in physics and collision!
# ============================================================================

extends CharacterBody2D


# ============================================================================
# EXPORTED VARIABLES - Settings We Can Change in the Editor!
# ============================================================================
# @export makes a variable show up in Godot's Inspector panel.
# This lets us tweak values without editing code!

@export var move_speed: float = 300.0  # Pixels per second the player moves


# ============================================================================
# REGULAR VARIABLES - Internal State
# ============================================================================

# For touch/click movement: where is the player trying to go?
var target_position: Vector2 = Vector2.ZERO

# Is the player currently moving to a clicked position?
var is_moving_to_target: bool = false

# How close to the target before we stop? (prevents jittering)
var arrival_threshold: float = 10.0


# ============================================================================
# BUILT-IN FUNCTIONS
# ============================================================================

# Called when the player first appears in the scene
func _ready() -> void:
	# Set our starting target to our current position
	target_position = position

	# Draw a simple colored circle for the player (since we don't have sprites)
	queue_redraw()  # This tells Godot to call _draw()

	print("Player ready at position: ", position)


# _draw() lets us draw shapes directly - great for prototyping!
func _draw() -> void:
	# Draw a filled circle for our player (cyan color)
	# draw_circle(center_offset, radius, color)
	draw_circle(Vector2.ZERO, 25, Color.CYAN)

	# Draw a smaller circle in the middle (like an eye/direction indicator)
	draw_circle(Vector2(0, -10), 8, Color.WHITE)


# Called every frame to handle movement
# "delta" is the time since last frame - use it for smooth movement!
func _physics_process(delta: float) -> void:
	# Get movement input from keyboard
	var input_direction = get_keyboard_input()

	# If player is using keyboard, prioritize that
	if input_direction != Vector2.ZERO:
		is_moving_to_target = false  # Cancel any click-movement
		velocity = input_direction * move_speed
	# Otherwise, check if we're moving to a clicked position
	elif is_moving_to_target:
		velocity = move_toward_target()
	else:
		# No input - slow down and stop
		velocity = velocity.move_toward(Vector2.ZERO, move_speed * delta * 10)

	# move_and_slide() is a CharacterBody2D function that handles
	# movement AND collision automatically. Super useful!
	move_and_slide()

	# Keep player inside the screen
	clamp_to_screen()


# Handle click/touch input
func _input(event: InputEvent) -> void:
	# Check for mouse click
	if event is InputEventMouseButton:
		if event.pressed and event.button_index == MOUSE_BUTTON_LEFT:
			target_position = event.position
			is_moving_to_target = true
			print("Moving to clicked position: ", target_position)

	# Check for touch screen tap
	if event is InputEventScreenTouch:
		if event.pressed:
			target_position = event.position
			is_moving_to_target = true
			print("Moving to touched position: ", target_position)


# ============================================================================
# HELPER FUNCTIONS - Breaking Complex Code into Simple Pieces
# ============================================================================
# Good practice: Make small functions that do ONE thing each!

# Get direction from keyboard input (WASD or Arrows)
func get_keyboard_input() -> Vector2:
	# Start with no movement
	var direction = Vector2.ZERO

	# Check each direction and add to our direction vector
	# Input.is_action_pressed() checks our input mappings from project.godot
	if Input.is_action_pressed("move_right"):
		direction.x += 1
	if Input.is_action_pressed("move_left"):
		direction.x -= 1
	if Input.is_action_pressed("move_down"):
		direction.y += 1
	if Input.is_action_pressed("move_up"):
		direction.y -= 1

	# normalized() makes the vector length = 1
	# This prevents diagonal movement from being faster!
	return direction.normalized()


# Calculate velocity to move toward clicked/touched position
func move_toward_target() -> Vector2:
	# Get direction from player to target
	var direction = (target_position - position).normalized()

	# Check if we've arrived
	var distance = position.distance_to(target_position)
	if distance < arrival_threshold:
		is_moving_to_target = false
		return Vector2.ZERO

	return direction * move_speed


# Keep the player inside the visible screen area
func clamp_to_screen() -> void:
	# Get the size of the game window
	var screen_size = get_viewport_rect().size

	# clamp() keeps a value between a min and max
	# We use 30 as padding so the player doesn't go right to the edge
	position.x = clamp(position.x, 30, screen_size.x - 30)
	position.y = clamp(position.y, 30, screen_size.y - 30)
