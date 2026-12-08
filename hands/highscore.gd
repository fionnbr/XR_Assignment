extends Label3D


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	if Quiz.record == -1:
		self.text = "Try to get all 10 Questions correct!!!"
	else:
		self.text = "Your best attempt: " + str(Quiz.record) + "/10"
	pass
