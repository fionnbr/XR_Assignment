extends Node3D

@export var record = null
@export var max = 9
@export var current = 0
@export var score = 0

var questions = [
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
		"question" : "What is Diggers job? 10!!!!",
		"answers" : ["oil tycoon", "digger", "politician", "miner"],
		"correct" : 1
	},
]

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	if record != null:
		$highscore.text = "Your best attempt: " + record + "/10"
		
	#else:
	#	$highscore.text = "Try to get 10/10 answers correct!"
	
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass

func start_quiz(path: String):
	
	current = 0
	score = 0
	
	var new_scene = load(path) as PackedScene
		
	get_tree().root.get_node("root").load_scene(new_scene)
	
	pass

func next_question():
	current += 1
	
	var next = load("res://hands/question.tscn") as PackedScene
	var end = load("res://hands/quiz.tscn") as PackedScene
	
	if current < max:
		get_tree().root.get_node("root").load_scene(next)
	else:
		get_tree().root.get_node("root").load_scene(end)
