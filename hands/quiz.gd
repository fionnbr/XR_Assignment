extends Node3D

@export var record = null
@export var max = 10
@export var current = 0
@export var score = 0
var selected = false
var released = true

var questions = [
	{
		"question" : "What is Diggers job?",
		"answers" : ["oil tycoon", "digger", "politician", "miner"],
		"correct" : 1
	},
	{
		"question" : "What is Diggers job? 2",
		"answers" : ["oil tycoon", "digger", "politician", "miner"],
		"correct" : 1
	},
	{
		"question" : "What is Diggers job?",
		"answers" : ["oil tycoon", "digger", "politician", "miner"],
		"correct" : 1
	},
	{
		"question" : "What is Diggers job?",
		"answers" : ["oil tycoon", "digger", "politician", "miner"],
		"correct" : 1
	},
	{
		"question" : "What is Diggers job?",
		"answers" : ["oil tycoon", "digger", "politician", "miner"],
		"correct" : 1
	},
	{
		"question" : "What is Diggers job?",
		"answers" : ["oil tycoon", "digger", "politician", "miner"],
		"correct" : 1
	},
	{
		"question" : "What is Diggers job?",
		"answers" : ["oil tycoon", "digger", "politician", "miner"],
		"correct" : 1
	},
	{
		"question" : "What is Diggers job?",
		"answers" : ["oil tycoon", "digger", "politician", "miner"],
		"correct" : 1
	},
	{
		"question" : "What is Diggers job? 9",
		"answers" : ["oil tycoon", "digger", "politician", "miner"],
		"correct" : 1
	},
	{
		"question" : "What is Diggers job? 10!!!!",
		"answers" : ["oil tycoon", "digger", "politician", "miner"],
		"correct" : 1
	},
	{
		"question" : "What is Diggers job? 11!!!!",
		"answers" : ["oil tycoon", "digger", "politician", "miner"],
		"correct" : 1
	},
	{
		"question" : "What is Diggers job? 12!!!!",
		"answers" : ["oil tycoon", "digger", "politician", "miner"],
		"correct" : 1
	},
	{
		"question" : "What is Diggers job? 13!!!!",
		"answers" : ["oil tycoon", "digger", "politician", "miner"],
		"correct" : 1
	},
	{
		"question" : "What is Diggers job? 14!!!!",
		"answers" : ["oil tycoon", "digger", "politician", "miner"],
		"correct" : 1
	},
	{
		"question" : "What is Diggers job? 15!!!!",
		"answers" : ["oil tycoon", "digger", "politician", "miner"],
		"correct" : 1
	},
]

var shuffled = []

# Called when the node enters the scene tree for the first time.
func _ready() -> void:	
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	if record != null:
		$highscore.text = "Your best attempt: " + record + "/10"	
	#else:
	#	$highscore.text = "Try to get 10/10 answers correct!"
	pass

func start_quiz(path: String):
	
	Quiz.current = 0
	Quiz.score = 0
	
	Quiz.shuffled = Quiz.questions.duplicate()
	Quiz.shuffled.shuffle()
	Quiz.shuffled.slice(0, 10)
	
	var new_scene = load(path) as PackedScene
	
	get_tree().root.get_node("root").load_scene(new_scene)
	
	pass

func next_question():
	await get_tree().create_timer(3.0)
	current += 1
	
	var next = load("res://hands/question.tscn") as PackedScene
	var end = load("res://hands/quiz.tscn") as PackedScene
	
	if current < max:
		get_tree().root.get_node("root").load_scene(next)
	else:
		#reset the current question counter and the shuffled set before ending
		current = 0
		shuffled = []
		get_tree().root.get_node("root").load_scene(end)
