extends Node

# Game Manager - handles persistent game data, progression, and features

signal coins_changed(new_amount: int)
signal score_changed(new_score: int)
signal achievement_unlocked(achievement_name: String)

# Game state
var total_coins: int = 100  # Starting coins
var high_score: int = 0
var total_games_played: int = 0
var daily_coins_collected: bool = false
var last_play_date: String = ""

# Achievement system
var achievements: Dictionary = {
	"first_game": false,
	"score_100": false,
	"score_500": false,
	"score_1000": false,
	"play_10_games": false,
	"collect_daily_reward": false
}

# File paths for save data
const SAVE_FILE = "user://game_save.dat"
const ACHIEVEMENTS_FILE = "user://achievements.dat"

func _ready():
	load_game_data()
	check_daily_reset()

func _notification(what):
	if what == NOTIFICATION_WM_CLOSE_REQUEST:
		save_game_data()

# Save/Load system
func save_game_data():
	var save_data = {
		"total_coins": total_coins,
		"high_score": high_score,
		"total_games_played": total_games_played,
		"daily_coins_collected": daily_coins_collected,
		"last_play_date": last_play_date,
		"achievements": achievements
	}
	
	var file = FileAccess.open(SAVE_FILE, FileAccess.WRITE)
	if file:
		file.store_string(JSON.stringify(save_data))
		file.close()

func load_game_data():
	if FileAccess.file_exists(SAVE_FILE):
		var file = FileAccess.open(SAVE_FILE, FileAccess.READ)
		if file:
			var json_string = file.get_as_text()
			file.close()
			
			var json = JSON.new()
			var parse_result = json.parse(json_string)
			
			if parse_result == OK:
				var save_data = json.data
				total_coins = save_data.get("total_coins", 100)
				high_score = save_data.get("high_score", 0)
				total_games_played = save_data.get("total_games_played", 0)
				daily_coins_collected = save_data.get("daily_coins_collected", false)
				last_play_date = save_data.get("last_play_date", "")
				achievements = save_data.get("achievements", achievements)

# Daily rewards system
func check_daily_reset():
	var current_date = Time.get_date_string_from_system()
	if last_play_date != current_date:
		daily_coins_collected = false
		last_play_date = current_date

func collect_daily_reward() -> int:
	if not daily_coins_collected:
		var reward = 50  # Daily reward amount
		add_coins(reward)
		daily_coins_collected = true
		check_achievement("collect_daily_reward")
		save_game_data()
		return reward
	return 0

# Currency management
func add_coins(amount: int):
	total_coins += amount
	coins_changed.emit(total_coins)

func spend_coins(amount: int) -> bool:
	if total_coins >= amount:
		total_coins -= amount
		coins_changed.emit(total_coins)
		return true
	return false

func get_coins() -> int:
	return total_coins

# Score management
func update_high_score(score: int):
	if score > high_score:
		high_score = score
		score_changed.emit(high_score)
		
		# Check score achievements
		if score >= 100:
			check_achievement("score_100")
		if score >= 500:
			check_achievement("score_500")
		if score >= 1000:
			check_achievement("score_1000")

# Game session management
func start_new_game():
	total_games_played += 1
	check_achievement("first_game")
	if total_games_played >= 10:
		check_achievement("play_10_games")

# Achievement system
func check_achievement(achievement_key: String):
	if achievements.has(achievement_key) and not achievements[achievement_key]:
		achievements[achievement_key] = true
		achievement_unlocked.emit(achievement_key)
		
		# Give reward for achievement
		match achievement_key:
			"first_game":
				add_coins(25)
			"score_100":
				add_coins(50)
			"score_500":
				add_coins(100)
			"score_1000":
				add_coins(200)
			"play_10_games":
				add_coins(150)
			"collect_daily_reward":
				pass  # Already rewarded

func get_achievement_progress() -> Dictionary:
	return achievements.duplicate()

# Special coin types that can be purchased
func get_special_coin_cost(coin_type: String) -> int:
	match coin_type:
		"golden_coin":
			return 10  # Costs 10 coins, worth 50 points
		"diamond_coin":
			return 25  # Costs 25 coins, worth 100 points
		_:
			return 1   # Regular coin costs 1 coin, worth 10 points

func get_special_coin_value(coin_type: String) -> int:
	match coin_type:
		"golden_coin":
			return 50
		"diamond_coin":
			return 100
		_:
			return 10
