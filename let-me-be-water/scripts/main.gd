extends Node

# Called when the node enters the scene tree for the first time.
func _ready():
	$OfficeRoom.enter($MC) # hand over the MC to Office room
# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass
func take_player(player : Player):
	player.reparent(self)
