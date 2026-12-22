# Rooms

All the rooms and what they contain.

---

## Room Layout

Every side-view room follows the same node structure:

```
OfficeRoom (Node2D)
├── OfficeSideView      (Sprite2D)
├── walls_collisions    (StaticBody2D)
├── Camera2D
├── Triggers            (Node2D)
├── Backline            (Marker2D)
├── Frontline           (Marker2D)
├── World               (Node2D, Y Sort Enabled)
└── Spawn               (Marker2D)
```

| Node | Purpose |
|---|---|
| **Office Perspective Sprite** | Background office image. |
| **World Collisions** | Collisions for cubicles, chairs, tables and walls in the world. |
| **Camera2D** | The room's camera. |
| **Trigger Collisions** | Trigger the top-down view of that local area (River's cubicle or the table). |
| **Backline / Frontline** | Depth markers. They mark the back and front of the floor for the player's depth scaling. |
| **World** | The y-sorted container for everything that needs to be drawn in depth order. The MC is reparented here while in the room, along with foreground cutouts (pillars, cubicle walls) and later NPCs/monsters. Godot draws whatever's lower on screen in front, so the MC can walk behind things. |
| **Spawn Point** | Where the MC spawns when this scene first loads. |
