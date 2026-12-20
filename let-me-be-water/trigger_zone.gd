extends Area2D

@export var zone : PackedScene


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	body_entered.connect(_on_body_entered)
	body_exited.connect(_on_body_exited)

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass
func _on_body_entered(body: Node2D) -> void:
	print(body.name, " entered ", name)
func _on_body_exited(body: Node2D) ->  void:
	print(body.name, " exited ", name)
