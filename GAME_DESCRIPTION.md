# Sori

**Sori** is a 2D puzzle-platformer made in Godot 4.7 ("my first game made for a gamejam", per `README.md`).

## Core Concept
You play as Sori through a series of short levels where the world exists in two states: **Dark** and **Light**. Switching states toggles which tilemap layer is active/collidable and changes the background (`scripts/level.gd`).

Each switch costs 1 life. You start a level with **4 lives**:
- Switching flips `Dark`/`Light` and reduces lives by 1.
- Sori's visuals and collision shape change based on remaining lives (`scripts/obj/sori.gd`).
- If you switch with no lives left, Sori dies and the level restarts.
- Collectible **stars** restore +1 life (up to 4) (`scripts/obj/star.gd`).

When stuck inside geometry after a switch, the player attempts a small upward "eject" to avoid getting trapped.

## Objective & Progression
- Reach the **goal flag** to complete a level (`scripts/obj/goal.gd`).
- The game has **7 levels** (`level_0`–`level_6`) tracked in `GameState` (`scripts/game_state.gd`).
- Completing a level unlocks the next one; progress is saved to `user://save.cfg`.
- Main menu/level selection uses a path-based pawn selector; unlocked levels can be entered from there.

## Controls (from `project.godot`)
- **Move:** `A/D` or `Left/Right`
- **Jump:** `W`, `Up`, or `Space`
- **Switch world:** `Shift`
- **Interact/confirm:** `Enter` or `Space`
- **Pause/back:** `Esc`

## Systems & Features
- Autosaved progress (unlocked level/current level/menu point).
- Settings with fullscreen toggle and Master/Music/SFX volume, saved to `user://settings.cfg`.
- Pause menu with resume/quit-to-main-menu.
- Pixel-art presentation (texture filtering off, canvas-items stretch), custom audio bus layout, mobile rendering target.

## Project Structure (high level)
- `scenes/menu/` – main menu, level selector, settings, credits, pause
- `scenes/levels/` – playable levels
- `scenes/objs/` – player, goal, star
- `scripts/` – game state, settings, level logic, object/menu scripts
- `assets/` – art, audio, GUI styles/fonts
