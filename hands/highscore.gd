extends Label3D


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	# on start the label will display this message
	if Quiz.record == -1:
		self.text = "Try to get all 10 Questions correct!!!"
	# after one attempt, the user's high score will be displayed
	else:
		self.text = "Your best attempt: " + str(Quiz.record) + "/10"
	pass
