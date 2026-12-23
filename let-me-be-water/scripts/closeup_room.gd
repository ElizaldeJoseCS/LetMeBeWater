extends Node2D

signal back_requested() 
@onready var world : Node2D = $World
@onready var entry : Marker2D = $Entry
@onready var camera : Camera2D = $Camera2D
@onready var exit_zone : Area2D = $ExitZone

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	exit_zone.body_entered.connect(_return_player)
	
func enter(player : Player, entry_point : Marker2D = null):
	player.reparent(world)
	if entry_point != null:
		player.global_position = entry_point.global_position
	else:
		player.global_position = entry.global_position
	player._setup_flat()
	camera.make_current()

func _return_player(body : Node2D):
	if body is Player:
		back_requested.emit()
