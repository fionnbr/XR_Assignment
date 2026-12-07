extends Node3D

@export var record = null

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	
	if record != null:
		$score.text = "Your best attempt: " + record + "/10"
		
	else:
		$score.text = "Try to get 10/10 answers correct!"
	pass
