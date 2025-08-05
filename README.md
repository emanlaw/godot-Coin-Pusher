# Coin Pusher Game

A 3D coin pusher game built with Godot 4.4, inspired by arcade coin pusher machines.

## Features

### Core Gameplay
- **3D Physics-Based Coin Dropping**: Realistic coin physics with gravity and collisions
- **Animated Pusher**: Mechanical pusher that moves back and forth to push coins
- **Scoring System**: Coins that fall off the front edge score points
- **Touch Controls**: Simple tap-to-drop coin mechanics (mobile-friendly)

### Game Features
- **Currency System**: Earn and spend coins
- **Daily Rewards**: Collect free coins daily
- **Achievement System**: Unlock achievements for various milestones
- **High Score Tracking**: Keep track of best scores
- **Save/Load System**: Persistent game data

### Planned Features
- **Special Coins**: Golden and diamond coins with higher values
- **Power-ups**: Special abilities like double points, coin magnets
- **Shop System**: Purchase special coins and power-ups
- **Quest System**: Daily and weekly challenges
- **3D Graphics**: Colorful and vibrant visual effects
- **Sound Effects**: Coin dropping, scoring, and ambient sounds
- **Particle Effects**: Visual feedback for scoring and special events

## Technical Details

### Built With
- **Engine**: Godot 4.4
- **Platform**: Mobile (Android/iOS) optimized
- **Physics**: 3D RigidBody physics for realistic coin behavior
- **Architecture**: Scene-based with autoloaded game manager

### Project Structure
```
CoinPusher/
├── scenes/              # Game scenes
│   ├── Main.tscn       # Main game scene
│   ├── MainMenu.tscn   # Main menu
│   ├── Coin.tscn       # Coin prefab
│   └── CoinPusherMachine.tscn  # Machine structure
├── scripts/            # Game scripts
│   ├── Main.gd         # Main game controller
│   ├── MainMenu.gd     # Menu controller
│   ├── Coin.gd         # Coin physics and behavior
│   ├── CoinPusherMachine.gd  # Machine controller
│   └── GameManager.gd  # Game state management
├── assets/             # Game assets
│   ├── models/         # 3D models
│   ├── textures/       # Textures and materials
│   └── sounds/         # Audio files
└── project.godot       # Godot project file
```

## Game Mechanics

### Coin Physics
- Coins are RigidBody3D objects with realistic physics
- Random spin applied for natural movement
- Collision detection with other coins and machine parts

### Scoring System
- Coins score points when they fall off the front edge
- Different coin types have different point values:
  - Regular Coin: 10 points
  - Golden Coin: 50 points
  - Diamond Coin: 100 points

### Economy
- Players start with 100 coins
- Earn coins by scoring points
- Spend coins to drop more coins
- Daily rewards provide free coins
- Achievements award bonus coins

## How to Play

1. **Start the Game**: Launch from the main menu
2. **Drop Coins**: Tap the "Drop Coin" button to drop a coin
3. **Score Points**: Try to position coins so they push other coins off the front edge
4. **Timing is Key**: Watch the pusher movement and time your drops
5. **Collect Rewards**: Return daily for free coins
6. **Unlock Achievements**: Complete various challenges for bonus rewards

## Development Status

### ✅ Completed
- Basic project setup with Godot 4.4
- Core game structure and scenes
- Basic coin physics and dropping mechanics
- Game manager with save/load system
- Main menu with navigation
- Daily reward system
- Achievement system framework

### 🚧 In Progress
- UI improvements and styling
- Sound effects and audio
- Visual effects and particles
- Special coin types

### 📋 Planned
- Shop system implementation
- Quest system
- Enhanced 3D graphics
- Mobile touch controls optimization
- Performance optimization
- App store deployment

## Installation & Development

1. **Install Godot 4.4**: Download from [godotengine.org](https://godotengine.org)
2. **Clone Repository**: `git clone <repository-url>`
3. **Open Project**: Open `project.godot` in Godot Editor
4. **Run Game**: Press F5 or click Play

## Contributing

This is a learning project, but contributions are welcome! Please feel free to:
- Report bugs
- Suggest features  
- Submit improvements
- Add documentation

## License

This project is open source. Feel free to learn from, modify, and distribute the code.

---

*Built with ❤️ using Godot Engine*
