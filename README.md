# Time Travel Challenge 🕰️

A beginner-friendly Godot 4 game that teaches history through interactive gameplay!

## 📚 What You'll Learn

This project is designed as a "Hello World" learning experience. By studying this code, you'll learn:

1. **Project Structure** - How Godot projects are organized
2. **Scenes & Nodes** - The building blocks of Godot games
3. **GDScript Basics** - Variables, functions, signals
4. **Game Loops** - How `_ready()`, `_process()`, and `_physics_process()` work
5. **Input Handling** - Keyboard, mouse, and touch controls
6. **UI Systems** - Menus, popups, buttons
7. **Game State** - Tracking score, levels, and progress
8. **Scene Transitions** - Moving between screens

---

## 🎮 How to Play

- **Move**: WASD or Arrow Keys (keyboard) / Click or tap (mouse/touch)
- **Interact**: Spacebar or Enter
- **Quit/Menu**: Escape key

### Goal
1. Explore each historical era
2. Collect all 3 glowing fact orbs
3. Answer the quiz correctly to time travel to the next era
4. Complete both eras to win!

---

## 🚀 Getting Started

### Step 1: Install Godot 4
1. Go to https://godotengine.org/download
2. Download **Godot 4.2** or newer (the standard version is fine)
3. Extract and run - no installation needed!

### Step 2: Open This Project
1. Open Godot
2. Click "Import"
3. Navigate to this folder (`time_travel_challenge`)
4. Select `project.godot`
5. Click "Import & Edit"

### Step 3: Run the Game
- Press **F5** or click the Play button (▶️) in the top-right
- The game will start in the Main Menu

---

## 📁 Project Structure

```
time_travel_challenge/
├── project.godot          # Project settings (start here!)
├── scripts/               # All the GDScript code
│   ├── game_manager.gd    # ⭐ START HERE - Game state & data
│   ├── main_menu.gd       # Menu screen logic
│   ├── player.gd          # ⭐ Player movement (study this!)
│   ├── fact_orb.gd        # Collectible items
│   ├── base_level.gd      # Shared level logic
│   ├── win_screen.gd      # Victory screen
│   └── game_over.gd       # Lose screen
├── scenes/
│   ├── ui/                # Menu and popup scenes
│   │   ├── main_menu.tscn
│   │   ├── win_screen.tscn
│   │   └── game_over.tscn
│   ├── levels/            # Game levels
│   │   ├── level_1.tscn   # 1963 - Civil Rights
│   │   └── level_2.tscn   # 1969 - Moon Landing
│   ├── player.tscn        # Player character
│   └── fact_orb.tscn      # Collectible template
└── assets/                # (Empty - add sprites/sounds here!)
```

---

## 📖 Recommended Reading Order

Start with these files in order:

### 1. `scripts/game_manager.gd`
- Learn about **Autoloads** (global scripts)
- See how game data is stored in **Dictionaries**
- Understand **functions** for managing state

### 2. `scripts/player.gd`
- Learn **movement with `_physics_process()`**
- See **input handling** for keyboard and touch
- Understand **Vector2** for 2D positions

### 3. `scripts/main_menu.gd`
- Learn about **signals** (button clicks)
- See how to **change scenes**
- Simple UI script example

### 4. `scripts/fact_orb.gd`
- Learn about **Area2D** collision detection
- See how to **emit custom signals**
- Understand **Tweens** for animation

### 5. `scripts/base_level.gd`
- See how levels share common code
- Learn **@onready** for node references
- Understand the quiz system

---

## 🔑 Key Concepts Explained

### Signals (Events)
```gdscript
# A signal is like shouting "something happened!"
signal fact_collected(fact_data)

# Other code can listen for it:
orb.fact_collected.connect(my_function)
```

### The Game Loop
```gdscript
func _ready():
    # Runs ONCE when scene loads
    print("I'm ready!")

func _process(delta):
    # Runs EVERY FRAME (60 times per second)
    # Use for: UI updates, simple animations

func _physics_process(delta):
    # Runs at FIXED intervals (good for movement)
    # Use for: Player movement, physics
```

### Input Handling
```gdscript
# Check if a key is currently held down
if Input.is_action_pressed("move_right"):
    position.x += speed * delta

# Check if a key was just pressed this frame
if Input.is_action_just_pressed("jump"):
    jump()
```

---

## 🎯 Challenges to Try

Once you understand the code, try these modifications:

### Easy
- [ ] Change the player's movement speed
- [ ] Add a new historical fact to Level 1
- [ ] Change the colors of the fact orbs

### Medium
- [ ] Add a third level (pick any decade!)
- [ ] Add a timer that counts down
- [ ] Make the player sprite an actual image

### Hard
- [ ] Add obstacles the player must avoid
- [ ] Add sound effects when collecting facts
- [ ] Save high scores between game sessions

---

## 🔧 Troubleshooting

**Game won't start?**
- Make sure you're using Godot 4.2 or newer
- Check the Output panel for error messages

**Player doesn't move?**
- Make sure the game window is focused
- Check that input mappings exist in Project Settings

**Scenes not loading?**
- Verify all file paths in `change_scene()` calls
- Make sure .tscn files exist in the correct folders

---

## 📚 Learn More

- [Official Godot Docs](https://docs.godotengine.org/en/stable/)
- [GDQuest (YouTube)](https://www.youtube.com/c/gdquest)
- [Godot Tutorials](https://godottutorials.com/)

---

Happy coding, and have fun traveling through time! 🚀
