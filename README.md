# Math Adventure — Knight Hacks VIII

A 2D platformer built in **GameMaker** during **Knight Hacks VIII**, UCF's annual 36-hour
hackathon. You play as a Knight who clears numbered targets and collects math-operator power-ups
to make it through four hand-built levels. All movement, physics, and collision are hand-coded in
GameMaker Language (GML) — no built-in physics engine.

> _Add a gameplay GIF or screenshot here — it's the first thing anyone looks at. Record a short
> clip of a level, drop it in a `screenshots/` folder, and reference it like:_
> `![Gameplay](screenshots/gameplay.gif)`

---

## Gameplay

The math theme drives the mechanics. Numbers are targets and operators are abilities:

- **Numbers (0–9):** clear a number by landing on it *from above*. Hit one from the side and the
  level restarts — so platforming precision matters.
- **➕ Plus:** unlocks a **double jump**
- **➖ Minus:** unlocks a **dash** (with a cooldown)
- **✖️ Multiply:** *creates* platforms/objects in the level
- **➗ Divide:** *destroys* objects in the level
- **Portal:** clearing a level's required targets opens the exit portal to the next level.

Reach the portal in each of the four levels to win. Watch out for death barriers.

## Controls

| Action | Keys |
| --- | --- |
| Move | `A` / `D` or `←` / `→` |
| Jump / Double jump | `W` or `↑` |
| Dash (after collecting Minus) | `Space` |

## Built with

- **GameMaker** (`.yyp` project) with all logic in **GameMaker Language (GML)**
- **Hand-coded physics** — custom gravity (`vspd += 0.3`), velocity-based movement, and manual
  collision via `place_meeting` / `move_and_collide` rather than GameMaker's built-in physics
- **Custom game objects** for the player (`KnightObj`), numbers, operators, portals, platforms
  (`Beams`), and hazards (`DeathWall`)
- **Four hand-designed levels** plus a title screen

## How the code is organized

```
.
├── JCKnightHacksVIII.yyp        # GameMaker project file — open this
├── objects/                     # Game logic (KnightObj, numbers, operators, Portal, ...)
│   └── KnightObj/               # Player: Create_0 (stats) + Step_0 (movement/physics)
├── sprites/                     # Art assets (Knight, numbers, operators, backdrops)
├── rooms/                       # TitleScreen + LevelOne–LevelFour
├── options/                     # Platform build options
└── datafiles/                   # Included game files
```

The core movement and physics live in `objects/KnightObj/Step_0.gml`; player stats
(jump height, move/dash speed, max jumps) are defined in `objects/KnightObj/Create_0.gml`.

## Running the game

1. Install [GameMaker](https://gamemaker.io/).
2. Open `JCKnightHacksVIII.yyp` in the GameMaker IDE.
3. Press **Run** (F5).

## About

Built solo at Knight Hacks VIII (October 2025).

**Christopher De Armas** — [GitHub](https://github.com/Christopher-DeArmas) ·
[LinkedIn](https://linkedin.com/in/christopherdearmas)
