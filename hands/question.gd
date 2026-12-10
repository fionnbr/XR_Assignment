extends Node3D


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	var quiz = get_node("/root/Quiz")
	var current_q = Quiz.shuffled[quiz.current]
	#the current question from the shuffled array is assigned
	
	# Labels in the scene are filled out with the Question and the 4 answer choices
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
	
	# if the question is correct the score for the current quiz increases by 1
	if int(question) == current_q["correct"]:
		Quiz.score += 1
		Audio.sfx_ding()# positive sfx plays
	else:
		Audio.sfx_buzz()# negetive sfx plays
	
	quiz.next_question() #the quiz continues to the next question
	pass
 
