# Architecture

An overview of how the game's scenes fit together.

---

## Scene Tree

```
Main
├── MC                    (Player)
└── Room1 (Node2D) - right now this is just the office room
└── Room2 (Node2D)
``

---

## Main

The root scene. **Main owns the player.** Rooms never have their own copy of the MC.

### Main Character (MC)

- Lives under Main.
- Gets handed to rooms with `enter(player)`, which reparents the MC into that room's `World` node.

See [`systems/player.md`](systems/player.md) for player behavior.
See [`systems/rooms.md`](systems/rooms.md) for room details.
---

## Planned
- **GameState**: an autoload that keeps track of game state (flags, inventory, choices) so it survives rooms being loaded and freed.
