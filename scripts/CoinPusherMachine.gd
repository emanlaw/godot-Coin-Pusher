extends StaticBody3D

# Coin Pusher Machine controller
class_name CoinPusherMachine

# Machine properties
var platform_size: Vector3 = Vector3(6, 0.2, 4)
var wall_height: float = 1.0

func _ready():
	# Set up the machine structure
	setup_collision_layers()

func setup_collision_layers():
	# Set collision layers for proper physics interaction
	collision_layer = 1  # Layer 1: Machine parts
	collision_mask = 2   # Collide with layer 2: Coins

func get_scoring_zone() -> AABB:
	# Return the area where coins score points (front edge of platform)
	var scoring_area = AABB()
	scoring_area.position = Vector3(-platform_size.x/2, 0, platform_size.z/2 - 0.5)
	scoring_area.size = Vector3(platform_size.x, 1.0, 0.5)
	return scoring_area

func is_coin_in_scoring_zone(coin_position: Vector3) -> bool:
	# Check if a coin position is in the scoring zone
	var scoring_zone = get_scoring_zone()
	return scoring_zone.has_point(coin_position)
