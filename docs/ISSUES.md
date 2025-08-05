# 🐛 Known Issues & Bugs

*Track all current bugs and issues that need to be fixed*

## 🔴 Critical Issues
*Issues that prevent the game from working properly*

### Issue #001 - Missing 3D Meshes
- **Status**: Open
- **Priority**: High
- **Description**: Pusher and platform don't have proper 3D meshes, only collision shapes
- **Steps to Reproduce**: 
  1. Open Main.tscn
  2. Run the game
  3. Notice invisible pusher and platform
- **Expected**: Visible 3D models for game objects
- **Actual**: Invisible collision shapes only
- **Assigned to**: 
- **Created**: 2025-08-05

### Issue #002 - Coin Collision Detection
- **Status**: Open  
- **Priority**: Medium
- **Description**: Coin collision with platform/other coins is commented out
- **Location**: `scripts/Coin.gd` line 26
- **Impact**: Coins don't interact properly with game objects
- **Created**: 2025-08-05

## 🟡 Medium Priority Issues

### Issue #003 - Missing Audio System
- **Status**: Open
- **Priority**: Medium
- **Description**: AudioStreamPlayer exists but no sounds are loaded or played
- **Impact**: No audio feedback for game actions
- **Created**: 2025-08-05

### Issue #004 - GameManager Integration
- **Status**: Open
- **Priority**: Medium
- **Description**: Main game doesn't connect to GameManager for coins/progression
- **Impact**: Score doesn't persist, no currency integration
- **Created**: 2025-08-05

## 🟢 Low Priority Issues

### Issue #005 - UI Styling
- **Status**: Open
- **Priority**: Low
- **Description**: Default Godot UI styling, needs custom theme
- **Impact**: Game looks unpolished
- **Created**: 2025-08-05

### Issue #006 - Mobile Controls
- **Status**: Open
- **Priority**: Low
- **Description**: Only mouse/touch button, needs gesture controls
- **Impact**: Limited mobile experience
- **Created**: 2025-08-05

---

## 📝 Issue Template
```
### Issue #XXX - [Title]
- **Status**: Open/In Progress/Testing/Closed
- **Priority**: Critical/High/Medium/Low
- **Description**: 
- **Steps to Reproduce**: 
- **Expected**: 
- **Actual**: 
- **Assigned to**: 
- **Created**: YYYY-MM-DD
- **Updated**: YYYY-MM-DD
- **Notes**: 
```

## 🏷️ Labels
- `bug` - Something isn't working
- `critical` - Game-breaking issue
- `ui` - User interface related
- `audio` - Sound/music related
- `physics` - Game physics issue
- `performance` - Performance optimization needed
- `mobile` - Mobile-specific issue
