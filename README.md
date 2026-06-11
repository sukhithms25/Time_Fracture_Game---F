# Time Fracture

A first-person 3D puzzle game built in **Godot 4.4** where you switch between **past** and **future** timelines to solve environmental puzzles and escape a fractured research facility.

## Controls

| Key | Action |
|-----|--------|
| `W A S D` | Move |
| `Mouse` | Look |
| `Space` | Jump |
| `Q` | Switch Timeline (Past ↔ Future) |
| `E` | Interact |
| `Esc` | Pause / Release Mouse |

## Project Structure

```
godot/
├── scenes/          # .tscn scene files
│   ├── core/        # Game, MainMenu, Intro, Credits, Ending
│   ├── player/      # Player character
│   ├── levels/      # Room 1-3 + TimeCoreNexus
│   ├── puzzles/     # Puzzle scenes
│   ├── interactables/ # Doors, switches, terminals
│   ├── ui/          # HUD, menus
│   └── effects/     # VFX (timeline flash, glitch, ghost)
├── scripts/         # .gd script files (mirrors scenes/)
├── assets/          # Models, textures, audio, fonts
└── data/            # JSON/resource data files
```

## Current Status

- [x] Project structure created
- [x] Player controller (FPS movement + interaction)
- [x] TimelineManager (autoload singleton)
- [x] TimelineObject (base class for timeline-reactive nodes)
- [x] Room 1 — Temporal Bridge (playable with timeline switching)
- [ ] Room 2 — Power Sector
- [ ] Room 3 — Sync Chamber
- [ ] TimeCoreNexus — Final area

## How to Run

1. Open the `godot/` folder in **Godot 4.4+**
2. Run the project (F5) — it launches `Game.tscn` → Room 1
3. Press `Q` to toggle between Past and Future timelines