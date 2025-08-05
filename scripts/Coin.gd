extends RigidBody3D

# Coin physics object for the coin pusher game
class_name Coin

# Signals
signal coin_fell
signal coin_scored(points: int)

# Coin properties
var value: int = 10
var has_scored: bool = false
var fall_threshold: float = -5.0  # Y position where coin is considered fallen

# Node references
@onready var visibility_notifier: VisibleOnScreenNotifier3D = $VisibleOnScreenNotifier3D

func _ready():
	# Set up physics properties
	mass = 0.1
	gravity_scale = 1.0
	
	# Connect visibility signals
	visibility_notifier.screen_exited.connect(_on_screen_exited)
	
	# Set up collision detection
	contact_monitor = true
	max_contacts_reported = 10
	# body_entered.connect(_on_body_entered)  # Will implement collision detection later
	
	# Add some random spin for realism
	angular_velocity = Vector3(
		randf_range(-2, 2),
		randf_range(-2, 2), 
		randf_range(-2, 2)
	)

func _process(_delta):
	# Check if coin has fallen below threshold
	if global_position.y < fall_threshold and not has_scored:
		_handle_coin_fell()

func _on_body_entered(body):
	# Handle collisions with other objects
	if body.name == "Platform":
		# Coin hit the platform - potential scoring opportunity
		_check_for_score()
	elif body is Coin:
		# Coin-to-coin collision - add some excitement
		_add_collision_effect()

func _check_for_score():
	# Check if coin is in scoring position (front edge of platform)
	if global_position.z > 1.0 and not has_scored:  # Adjust threshold as needed
		has_scored = true
		coin_scored.emit(value)
		
		# Visual/audio feedback for scoring
		_play_score_effect()
		
		# Remove coin after short delay
		await get_tree().create_timer(1.0).timeout
		queue_free()

func _handle_coin_fell():
	# Coin fell off the machine without scoring
	coin_fell.emit()
	
	# Remove coin after falling
	await get_tree().create_timer(2.0).timeout
	queue_free()

func _on_screen_exited():
	# Clean up coin if it goes completely off screen
	if not has_scored:
		coin_fell.emit()
	queue_free()

func _add_collision_effect():
	# Add visual/audio effect for coin collisions
	# This could trigger particle effects, sound, etc.
	pass

func _play_score_effect():
	# Play scoring effects
	# Could include particle effects, sound, screen shake, etc.
	print("Coin scored! +" + str(value) + " points")

func set_coin_value(new_value: int):
	# Allow different coin values (bronze, silver, gold, etc.)
	value = new_value

func get_coin_value() -> int:
	return value
