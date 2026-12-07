extends Node3D

@export var current_q = "What does Digger own in Digger?"

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	
	$q.text = current_q
	pass
