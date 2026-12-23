extends Node
@onready var mc : Player = $MC
@onready var curr_sideroom : Node2D = $OfficeRoom
var curr_closeup : Node2D = null
var _return_point : Marker2D = null

# Called when the node enters the scene tree for the first time.
func _ready():	
	#connect main's top down scene request handler to the current rooms closeup signal, CONNECT_DEFERRED just 
	#makes it run at the end of the frame to avoid physics issues and other weird things.
	curr_sideroom.closeup_requested.connect(_on_closeup_requested, CONNECT_DEFERRED) 
	# pass the player to the current perspective room 
	curr_sideroom.enter(mc)
	
# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass
func take_player():
	mc.reparent(self)
	
#on_closeup_requested. That handler does the "push":
func _on_closeup_requested(scene: PackedScene, return_point: Marker2D):
	print(scene, return_point)
#Create it: call instantiate() on the PackedScene. That turns the scene file into actual nodes and returns the root node. Nothing appears yet, because it isn't in the tree.
#Add it: add_child() the new node to Main, or to a dedicated container node. Now it's part of the game and its _ready() runs.
#Freeze the room: set the current room's process_mode to PROCESS_MODE_DISABLED and its visible to false.
#Remember how to get back: push the close-up onto your view-stack array, and store the return_point alongside it so the pop step knows where to put MC.
#Hand over the player: call the close-up's enter(player). Just like the room, it moves MC into its own World node, places MC at its entry marker, and makes its camera current.
#Listen for leaving: connect the close-up's own back_requested signal (from its exit zone) to Main's pop handler.
