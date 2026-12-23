extends Node2D
@export var back_line : Marker2D
@export var front_line : Marker2D
@export var min_scale : float = 0.2 # far away
@export var max_scale : float = 0.6  # close 
@export var world_node : Node2D
@export var spawn : Marker2D

@onready var triggers : Node2D = $Triggers
@onready var camera : Camera2D = $Camera2D

signal closeup_requested(scene: PackedScene, return_point: Marker2D)


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	for child in triggers.get_children():
		child.closeup_requested.connect(closeup_requested.emit)
		print(child.name)
		
func enter(player: Player, entry_point : Marker2D = null):
	player.reparent(world_node)
	if entry_point != null:
		player.global_position = entry_point.global_position
	else:
		player.global_position = spawn.global_position
	player._setup_depth(back_line.global_position.y, front_line.global_position.y, min_scale, max_scale)
	camera.make_current()
