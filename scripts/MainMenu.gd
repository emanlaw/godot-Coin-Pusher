extends Control

# Main Menu controller
class_name MainMenu

# Node references
@onready var play_button: Button = $VBoxContainer/PlayButton
@onready var shop_button: Button = $VBoxContainer/ShopButton
@onready var achievements_button: Button = $VBoxContainer/AchievementsButton
@onready var settings_button: Button = $VBoxContainer/SettingsButton
@onready var exit_button: Button = $VBoxContainer/ExitButton
@onready var daily_reward_button: Button = $DailyRewardButton
@onready var coins_label: Label = $StatsContainer/CoinsLabel
@onready var high_score_label: Label = $StatsContainer/HighScoreLabel

# Game manager reference
var game_manager

func _ready():
	# Get game manager instance
	game_manager = get_node("/root/GameManager") if get_node_or_null("/root/GameManager") else null
	
	# Connect button signals
	play_button.pressed.connect(_on_play_pressed)
	shop_button.pressed.connect(_on_shop_pressed)
	achievements_button.pressed.connect(_on_achievements_pressed)
	settings_button.pressed.connect(_on_settings_pressed)
	exit_button.pressed.connect(_on_exit_pressed)
	daily_reward_button.pressed.connect(_on_daily_reward_pressed)
	
	# Update UI
	update_stats_display()
	update_daily_reward_button()

func update_stats_display():
	if game_manager:
		coins_label.text = "Coins: " + str(game_manager.get_coins())
		high_score_label.text = "High Score: " + str(game_manager.high_score)

func update_daily_reward_button():
	if game_manager:
		if game_manager.daily_coins_collected:
			daily_reward_button.text = "Claimed!"
			daily_reward_button.disabled = true
		else:
			daily_reward_button.text = "Daily Reward"
			daily_reward_button.disabled = false

func _on_play_pressed():
	# Start the main game
	get_tree().change_scene_to_file("res://scenes/Main.tscn")

func _on_shop_pressed():
	# Open shop (to be implemented)
	print("Shop coming soon!")
	# get_tree().change_scene_to_file("res://scenes/Shop.tscn")

func _on_achievements_pressed():
	# Open achievements (to be implemented)
	print("Achievements coming soon!")
	# get_tree().change_scene_to_file("res://scenes/Achievements.tscn")

func _on_settings_pressed():
	# Open settings (to be implemented)
	print("Settings coming soon!")
	# get_tree().change_scene_to_file("res://scenes/Settings.tscn")

func _on_exit_pressed():
	# Exit the game
	get_tree().quit()

func _on_daily_reward_pressed():
	if game_manager:
		var reward = game_manager.collect_daily_reward()
		if reward > 0:
			show_reward_popup(reward)
			update_stats_display()
			update_daily_reward_button()

func show_reward_popup(amount: int):
	# Create a simple popup for the daily reward
	var popup = AcceptDialog.new()
	popup.dialog_text = "Daily Reward Collected!\n+" + str(amount) + " Coins"
	popup.title = "Reward!"
	add_child(popup)
	popup.popup_centered()
	
	# Auto-close after 3 seconds
	await get_tree().create_timer(3.0).timeout
	if popup and is_instance_valid(popup):
		popup.queue_free()
