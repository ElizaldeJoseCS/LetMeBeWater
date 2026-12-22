# Player

All things revolving around player behavior.

The player script defines `class_name Player`, so other scripts can easily reference the player and its methods (for example, typing an export as `Player`).

---

## Exports

Exports are the Godot equivalent of Unity's `[SerializeField]`: variables you can edit in the Inspector.

| Export | Type | Description |
|---|---|---|
| `speed` | `float` | Base movement speed |
| `animated_sprite` | `AnimatedSprite2D` | The child animated sprite node to the player|
| `collider` | `ColliderShape2D` | The child collider node to the player|
---

## Movement

1. Get the direction the player is moving with `Input.get_vector(...)`. You pass in the movement input action names.
2. Set the player's `velocity` to `direction * curr_speed`. (`curr_speed` is determined by the depth if the room has perspective.)
3. Finally, apply the movement every frame with `move_and_slide()`, which moves the player using `velocity` and handles collisions with walls.

---

## Depth Scaling

Each room passes its own scaling factors to the player, so the player is set up with the right scaling for each room.

1. Each room has a **min scale** (the player is far back in perspective) and a **max scale** (the player is up close to the front in perspective).
2. The room passes these to the player by calling the player's `_setup_depth()` function. All it does is set the player's scaling variables:
   - `back_y`
   - `front_y`
   - `back_scale`
   - `front_scale`
3. In `_physics_process`, we calculate where the player is between the back and front on the y-axis with `inverse_lerp(...)`. It returns a value between 0 and 1: **0 is the back** and **1 is the front**.
4. We clamp that value between 0 and 1, then calculate the current scale from it with `lerp(...)` and apply it to the sprite.

---

## Animations

Play animations depending on the player's movement, for example whether the player is moving, crouching, hiding, etc.

---

## Ownership

None of the rooms own a copy of the MC node. The **Main** node owns the player. Whenever the MC gets loaded into a new room, Main reparents the MC to that room's `World` node.
