class_name Player
extends CharacterBody2D
@export var speed : float = 200
@onready var animated_sprite: AnimatedSprite2D = $AnimatedSprite2D
@onready var collider : CollisionShape2D = $CollisionShape2D
var back_y : float = 0 # farthest up where the scaling stops changing in perspective (smallest the sprites get)
var front_y : float = 0 # farthest down where the scaling stops changing in perspective (biggest the sprites get)
var back_scale : float= 1.0 # scale the character down to some height based on its surrounding 
var front_scale : float = 1.0 # same for this but scale either up / not at all
var reference_scale: float = 0.28

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	reference_scale = animated_sprite.scale.x

func _physics_process(_delta: float) -> void:
	var direction = Input.get_vector("move_left", "move_right", "move_up", "move_down")
	var curr_speed : float = speed
	if back_scale != front_scale: #we are in perspective
		var relative_pos = inverse_lerp(back_y, front_y, global_position.y)
		relative_pos = clamp(relative_pos, 0, 1)
		var curr_scale = lerp(back_scale, front_scale, relative_pos)
		animated_sprite.scale.x = curr_scale
		animated_sprite.scale.y = curr_scale
		collider.scale.x = curr_scale / reference_scale
		curr_speed = speed * (curr_scale / reference_scale)
	velocity = direction * curr_speed
	if Input.is_action_pressed("crouch"):
		animated_sprite.animation = "crouch"
		animated_sprite.flip_h = velocity.x < 0
	elif velocity != Vector2.ZERO:
		animated_sprite.animation = "walk_sideways"
		animated_sprite.flip_h = velocity.x < 0
	else:
		animated_sprite.animation = "idle"
	animated_sprite.play()
		
	move_and_slide()

func _setup_depth(_back_y:float, _front_y: float, _back_scale: float, _front_scale: float) -> void:
	if _back_y == _front_y:
		push_error("Error: the y values of the front/back of the room are the same")
		return
	back_y = _back_y
	front_y = _front_y
	back_scale = _back_scale
	front_scale = _front_scale

func _setup_flat():
	back_scale = front_scale
	animated_sprite.scale.x = reference_scale
	animated_sprite.scale.y = reference_scale
	collider.scale.x = 1
	collider.scale.y = 1
	
