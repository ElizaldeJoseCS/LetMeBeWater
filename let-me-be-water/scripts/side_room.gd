extends Node2D
@export var back_line : Marker2D
@export var front_line : Marker2D
@export var min_scale : float = 0.2 # far away
@export var max_scale : float = 0.6  # close 
@export var world_node : Node2D
@export var spawn : Marker2D

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass
func enter(player: Player):
	player.reparent(world_node)
	player.global_position = spawn.global_position
	player._setup_depth(back_line.global_position.y, front_line.global_position.y, min_scale, max_scale)
