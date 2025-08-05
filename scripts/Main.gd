extends Node3D

# Main game controller for Coin Pusher
class_name Main

# Game variables
var score: int = 0
var coins_remaining: int = 10
var game_running: bool = true

# Node references
@onready var coin_spawner: Node3D = $CoinSpawner
@onready var score_label: Label = $UI/ScoreLabel
@onready var coin_button: Button = $UI/CoinButton
@onready var pusher: RigidBody3D = $CoinPusherMachine/Pusher
@onready var audio_player: AudioStreamPlayer = $AudioStreamPlayer

# Coin prefab scene
var coin_scene = preload("res://scenes/Coin.tscn")

# Pusher movement
var pusher_direction: int = 1
var pusher_speed: float = 2.0
var pusher_range: float = 1.5

func _ready():
	# Connect button signal
	coin_button.pressed.connect(_on_coin_button_pressed)
	
	# Start pusher movement
	start_pusher_animation()
	
	# Update UI
	update_ui()

func _process(delta):
	# Animate pusher back and forth
	animate_pusher(delta)

func animate_pusher(delta: float):
	# Move pusher back and forth
	var current_pos = pusher.position
	current_pos.z += pusher_direction * pusher_speed * delta
	
	# Reverse direction at limits
	if current_pos.z > pusher_range:
		pusher_direction = -1
	elif current_pos.z < -pusher_range:
		pusher_direction = 1
	
	pusher.position = current_pos

func start_pusher_animation():
	# Create a tween for smooth pusher movement
	var tween = create_tween()
	tween.set_loops()
	tween.tween_method(move_pusher, -pusher_range, pusher_range, 2.0)
	tween.tween_method(move_pusher, pusher_range, -pusher_range, 2.0)

func move_pusher(z_pos: float):
	pusher.position.z = z_pos

func _on_coin_button_pressed():
	if coins_remaining > 0:
		spawn_coin()
		coins_remaining -= 1
		update_ui()

func spawn_coin():
	# Create a new coin at the spawner position
	var coin = coin_scene.instantiate()
	add_child(coin)
	
	# Position coin at spawner with slight random offset
	var spawn_pos = coin_spawner.global_position
	spawn_pos.x += randf_range(-0.3, 0.3)
	coin.global_position = spawn_pos
	
	# Connect coin signals
	coin.coin_fell.connect(_on_coin_fell)
	coin.coin_scored.connect(_on_coin_scored)

func _on_coin_fell():
	# Handle when coin falls off the edge (no points)
	print("Coin fell off the edge")

func _on_coin_scored(points: int):
	# Handle when coin scores points
	score += points
	update_ui()
	print("Scored: ", points, " points!")

func update_ui():
	score_label.text = "Score: " + str(score)
	coin_button.text = "Drop Coin (" + str(coins_remaining) + ")"
	
	if coins_remaining <= 0:
		coin_button.disabled = true

func reset_game():
	# Reset game state
	score = 0
	coins_remaining = 10
	coin_button.disabled = false
	update_ui()
	
	# Remove all existing coins
	for child in get_children():
		if child.has_method("get_coin_value"):  # Check if it's a coin
			child.queue_free()
