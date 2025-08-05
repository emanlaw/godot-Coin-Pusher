# 🔥 Firebase Integration Plan

## Firebase Services for Coin Pusher Game

### 🗄️ Firestore Database Structure

```
players/{playerId}
├── profile
│   ├── display_name: string
│   ├── created_at: timestamp
│   ├── last_seen: timestamp
│   └── device_info: object
├── game_data
│   ├── total_coins: number
│   ├── high_score: number
│   ├── total_games: number
│   ├── coins_spent: number
│   └── playtime_minutes: number
├── achievements
│   ├── first_game: boolean
│   ├── score_100: boolean
│   ├── score_500: boolean
│   └── [achievement_id]: boolean
├── daily_rewards
│   ├── last_collected: timestamp
│   ├── streak_count: number
│   └── total_collected: number
└── settings
    ├── sound_enabled: boolean
    ├── music_enabled: boolean
    └── haptic_enabled: boolean

leaderboards/
├── daily_high_scores/{playerId}
│   ├── score: number
│   ├── player_name: string
│   └── timestamp: timestamp
├── weekly_high_scores/{playerId}
└── all_time_high_scores/{playerId}

game_config/
├── coin_values
│   ├── regular_coin: 10
│   ├── golden_coin: 50
│   └── diamond_coin: 100
├── shop_prices
│   ├── coin_pack_small: 100
│   └── coin_pack_large: 500
└── daily_reward_amounts
    └── base_reward: 50
```

### 🔐 Authentication Strategy

**Phase 1: Anonymous Authentication**
- Start players immediately without signup
- Automatic anonymous account creation
- Local data automatically synced to cloud

**Phase 2: Social Login (Optional)**
- Link anonymous account to Google/Apple ID
- Preserve all progress when linking
- Enable cross-device sync

### 📱 Implementation Plan

#### Step 1: Firebase Setup
```bash
# Add Firebase to Godot project
1. Create Firebase project
2. Download google-services.json (Android)
3. Add Godot Firebase plugin
4. Configure authentication and Firestore
```

#### Step 2: Code Integration
```gdscript
# Firebase Manager (singleton)
extends Node

var auth: FirebaseAuth
var firestore: FirebaseFirestore
var user_id: String

func _ready():
    auth = Firebase.Auth
    firestore = Firebase.Firestore
    auth.auth_request.connect(_on_auth_request)
    
    # Start with anonymous auth
    auth.login_anonymous()

func save_player_data(data: Dictionary):
    if user_id.is_empty():
        return
        
    firestore.collection("players").document(user_id).update(data)

func load_player_data() -> Dictionary:
    if user_id.is_empty():
        return {}
        
    var doc = await firestore.collection("players").document(user_id).get()
    return doc.doc_fields if doc else {}
```

#### Step 3: Offline-First Design
```gdscript
# Hybrid save system
func save_game_data():
    # Always save locally first
    save_local_data()
    
    # Then sync to cloud if online
    if Firebase.Auth.current_user:
        sync_to_cloud()

func load_game_data():
    # Load local data
    var local_data = load_local_data()
    
    # Try to get cloud data
    var cloud_data = await load_cloud_data()
    
    # Merge data (cloud wins for most recent)
    return merge_save_data(local_data, cloud_data)
```

### 💰 Cost Estimation

**Free Tier Limits:**
- **Storage**: 1GB (plenty for player data)
- **Reads**: 50,000/day (166 per user with 300 DAU)
- **Writes**: 20,000/day (66 per user with 300 DAU)

**Usage per Player per Day:**
- Game sessions: ~5 writes (save progress)
- Leaderboard checks: ~3 reads
- Daily reward: ~1 write
- **Total**: ~4 writes, ~3 reads per player/day

**Scalability:**
- Free tier supports ~5,000 DAU comfortably
- Paid tier starts at $0.18 per 100K operations
- Very cost-effective even at scale

### 🔧 Development Phases

**Phase 1: Basic Integration (Week 1)**
- [ ] Firebase project setup
- [ ] Anonymous authentication
- [ ] Basic save/load to Firestore
- [ ] Offline support

**Phase 2: Enhanced Features (Week 2)**
- [ ] Leaderboards implementation
- [ ] Achievement cloud sync
- [ ] Daily reward tracking
- [ ] Remote config for game balance

**Phase 3: Advanced Features (Week 3)**
- [ ] Social authentication option
- [ ] Anti-cheat measures
- [ ] Analytics integration
- [ ] A/B testing framework

## 🎯 **Recommendation:**
**Go with Firebase!** It's perfect for your coin pusher game and will handle everything you need for free initially, with seamless scaling as you grow.

Would you like me to help you start the Firebase integration after we commit the documentation?
