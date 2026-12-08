extends Node3D


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	var quiz = get_node("/root/Quiz")
	var current_q = Quiz.shuffled[quiz.current]
	
	$num.text = "Question %s" % [str(quiz.current + 1)]
	$q.text = current_q["question"]
	
	
	$A/ans_a.text = current_q["answers"][0]
	$B/ans_b.text = current_q["answers"][1]
	$C/ans_c.text = current_q["answers"][2]
	$D/ans_d.text = current_q["answers"][3]
	
   
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	
	pass

func answer(question: String):
	var quiz = get_node("/root/Quiz")
	var current_q = Quiz.shuffled[quiz.current]
	
	if int(question) == current_q["correct"]:
		Quiz.score += 1
	
	quiz.next_question()	
	pass
 
