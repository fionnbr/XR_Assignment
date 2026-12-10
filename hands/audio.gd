extends Node3D

#audiostreamplayer nodes
@onready var boom = $boom
@onready var ding = $ding
@onready var buzz = $buzz

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass

#plays the sfx when called
func sfx_boom():
	boom.play()
	
func sfx_ding():
	ding.play()
	
func sfx_buzz():
	buzz.play()
