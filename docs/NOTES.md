# 📋 Development Notes & Miscellaneous

*General development notes, research, decisions, and miscellaneous documentation*

## 🧠 Design Decisions

### Decision #001 - Game Engine Choice
- **Date**: 2025-08-05
- **Decision**: Use Godot 4.4 instead of Unity or Unreal
- **Reasoning**: 
  - Free and open source
  - Excellent 3D physics system
  - Mobile deployment capabilities
  - Lightweight and fast development
  - Good documentation and community
- **Impact**: Faster development cycle, no licensing costs

### Decision #002 - Programming Language
- **Date**: 2025-08-05
- **Decision**: Use GDScript instead of C#
- **Reasoning**:
  - Native Godot language
  - Faster prototyping
  - Better integration with Godot features
  - Simpler deployment
- **Impact**: Easier development, platform compatibility

### Decision #003 - Physics Approach
- **Date**: 2025-08-05
- **Decision**: Use RigidBody3D for coins instead of kinematic
- **Reasoning**:
  - More realistic physics simulation
  - Natural coin stacking behavior
  - Automatic collision responses
  - Better gameplay feel
- **Impact**: More engaging gameplay, realistic coin behavior

### Decision #004 - Save System Architecture
- **Date**: 2025-08-05
- **Decision**: Local save files + Firebase cloud backup
- **Reasoning**:
  - Offline functionality
  - Cross-device synchronization
  - Data redundancy
  - Gradual online feature rollout
- **Impact**: Better user experience, data safety

## 🔬 Research Notes

### Research #001 - Mobile Game Monetization
- **Date**: 2025-08-05
- **Topic**: Free-to-play mobile game revenue models
- **Key Findings**:
  - In-app purchases generate 76% of mobile game revenue
  - Daily active users spend average $4.2 per month
  - Retention rate crucial: Day 1 (77%), Day 7 (26%), Day 30 (8%)
  - Ads can supplement revenue without hurting core gameplay
- **Application**: Design non-intrusive monetization features

### Research #002 - Coin Pusher Mechanics
- **Date**: 2025-08-05
- **Topic**: Real arcade coin pusher physics and psychology
- **Key Findings**:
  - Edge detection is crucial for satisfaction
  - Pusher timing creates skill element
  - Coin stacking creates anticipation
  - Visual/audio feedback increases engagement
- **Application**: Focus on satisfying edge physics and feedback

### Research #003 - Firebase for Games
- **Date**: 2025-08-05
- **Topic**: Firebase services for mobile games
- **Relevant Services**:
  - Firestore: Player data, leaderboards
  - Authentication: User accounts
  - Cloud Functions: Server logic
  - Remote Config: A/B testing
  - Analytics: Player behavior tracking
- **Cost**: Free tier sufficient for initial launch

## 💡 Ideas & Inspiration

### Idea #001 - Seasonal Events
- **Concept**: Time-limited events with special rewards
- **Examples**:
  - Halloween: Pumpkin coins with bonus points
  - Christmas: Gift box collectibles
  - New Year: Firework effects on scoring
- **Implementation**: Event manager system with date checking

### Idea #002 - Social Competition
- **Concept**: Friend challenges and tournaments
- **Features**:
  - Weekly tournaments with leaderboards
  - Friend challenges with stakes
  - Guild/team system for cooperation
- **Technical**: Firebase for user management and data sync

### Idea #003 - AR Mode
- **Concept**: Augmented reality coin pusher on real surfaces
- **Implementation**: Use ARCore/ARKit to place 3D machine
- **Benefits**: Unique selling proposition, viral marketing potential
- **Challenges**: Device compatibility, development complexity

## 🛠️ Technical Notes

### Technical Note #001 - Performance Optimization
- **Topic**: Mobile performance considerations
- **Key Points**:
  - Limit active coins to 50-100 maximum
  - Use object pooling for coin instances
  - LOD system for distant objects
  - Simplified physics for background coins
- **Implementation Priority**: Medium

### Technical Note #002 - Save Data Structure
```json
{
  "player_id": "uuid",
  "total_coins": 1500,
  "high_score": 2400,
  "achievements": {
    "first_game": true,
    "score_100": true
  },
  "daily_rewards": {
    "last_collected": "2025-08-05",
    "streak": 3
  },
  "statistics": {
    "games_played": 45,
    "total_score": 15600,
    "coins_spent": 890
  }
}
```

### Technical Note #003 - Firebase Security Rules
```javascript
rules_version = '2';
service cloud.firestore {
  match /databases/{database}/documents {
    match /players/{userId} {
      allow read, write: if request.auth != null && request.auth.uid == userId;
    }
    match /leaderboards/{document=**} {
      allow read: if true;
      allow write: if request.auth != null;
    }
  }
}
```

## 📊 Analytics Planning

### Metric #001 - Core Gameplay Metrics
- **DAU/MAU**: Daily and monthly active users
- **Session Length**: Average time per play session
- **Retention**: Day 1, 7, 30 retention rates
- **Coin Drop Rate**: Coins dropped per session
- **Score Distribution**: Player score analysis

### Metric #002 - Monetization Metrics
- **ARPU**: Average revenue per user
- **Conversion Rate**: Free to paying user conversion
- **LTV**: Customer lifetime value
- **Purchase Frequency**: How often users buy coins

### Metric #003 - Feature Usage
- **Daily Reward Collection**: Percentage who collect daily
- **Achievement Completion**: Which achievements are unlocked most
- **Special Coin Usage**: Adoption of premium coin types
- **Session End Reasons**: Why players stop playing

## 🎮 Competitive Analysis

### Competitor #001 - Coin Pusher (by Italic Games)
- **Strengths**: Polished 3D graphics, smooth physics, regular updates
- **Weaknesses**: Heavy monetization, ads, pay-to-win elements
- **Opportunities**: Less intrusive monetization, skill-based gameplay

### Competitor #002 - Pusher Master
- **Strengths**: Simple controls, satisfying physics, good retention
- **Weaknesses**: Outdated graphics, limited features
- **Opportunities**: Modern 3D graphics, social features

## 📅 Development Log

### Log Entry #001 - Project Kickoff
- **Date**: 2025-08-05
- **Activity**: Initial project setup and architecture
- **Accomplishments**:
  - Godot installation and project creation
  - Basic scene structure implementation
  - Core game mechanics prototyping
  - Documentation system setup
- **Next Steps**: Visual assets, audio integration, Firebase setup

---

## 📝 Note Template
```
### [Type] #XXX - [Title]
- **Date**: YYYY-MM-DD
- **Topic/Decision/Activity**: 
- **Key Points/Reasoning**: 
- **Impact/Application**: 
- **References**: 
- **Follow-up**: 
```

## 🏷️ Note Categories
- `decision` - Design or technical decisions
- `research` - Market or technical research
- `idea` - Creative concepts and inspiration
- `technical` - Development notes and solutions
- `analytics` - Metrics and measurement planning
- `competitor` - Competitive analysis
- `log` - Development diary entries
