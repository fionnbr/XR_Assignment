extends Node3D

@export var record = -1
@export var max = 10
@export var current = 0
@export var score = 0
var selected = false
var released = true

var questions = [
	{
		"question" : "What is Digger Rockwell's job in the film Digger?",
		"answers" : ["Oil Tycoon", "Digger", "Politician", "Miner"],
		"correct" : 0
	},
	{
		"question" : "What creature does The Thing start as?",
		"answers" : ["Panda", "Sheep", "Dog", "Cow"],
		"correct" : 2
	},
	{
		"question" : "How many members are in The Fellowship of The Ring",
		"answers" : ["7", "11", "4", "9"],
		"correct" : 3
	},
	{
		"question" : "What does a Blade Runner do?",
		"answers" : ["Run Marathons", "Fence", "Hunt Replicants", "Drive Cars"],
		"correct" : 2
	},
	{
		"question" : "The name of the painting stolen in The Grand Budapest Hotel?",
		"answers" : ["Boy With Apple", "Mona Lisa", "Girl With Pearl", "Child with Spoon"],
		"correct" : 0
	},
	{
		"question" : "What weapon does the main character use in Kill Bill?",
		"answers" : ["Pen", "Katana", "Axe", "Scythe"],
		"correct" : 1
	},
	{
		"question" : "Who plays the lead in Alien?",
		"answers" : ["Shelly Duval", "Sigourney Weaver", "Tilda Swinton", "Zendaya"],
		"correct" : 1
	},
	{
		"question" : "Who is the director of the Mad Max Franchise?",
		"answers" : ["Steven Spielberg", "Ben Stiller", "Martin Scorsesse", "George Miller"],
		"correct" : 3
	},
	{
		"question" : "What causes the protagonist stress in Eraserhead?",
		"answers" : ["Job", "Baby", "Cost of Living", "The Weather"],
		"correct" : 1
	},
	{
		"question" : "What is the name of the protagonist in Akira?",
		"answers" : ["John", "Kanaeda", "Tetsuo", "Akira"],
		"correct" : 2
	},
	{
		"question" : "Blade is half human and half what?",
		"answers" : ["Vampire", "Zombie", "Ghoul", "Wolf"],
		"correct" : 0
	},
	{
		"question" : "What is the artist of Angel's EGg well known for?",
		"answers" : ["Final Fantasy", "GTA", "Mario", "Minecraft"],
		"correct" : 0
	},
	{
		"question" : "Who plays the mentor of Will in Good Will Hunting?",
		"answers" : ["Al Pacino", "Willem Dafoe", "Robin Williams", "Stellen Skarsgard"],
		"correct" : 2
	},
	{
		"question" : "Where does Trainspotting take place?",
		"answers" : ["Scotland", "Wales", "England", "Isle of Man"],
		"correct" : 0
	},
	{
		"question" : "Who is the Bad in the Good, The Bad and the Ugly?",
		"answers" : ["Clint Eastwood", "Lee Van Cleef", "Eli Wallach", "Arthur Morgan"],
		"correct" : 1
	},
]

var shuffled = []

# Called when the node enters the scene tree for the first time.
func _ready() -> void:	
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass

func start_quiz(path: String):
	
	Quiz.current = 0
	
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
		
		#updates the highscore
		if Quiz.score > Quiz.record:
			Quiz.record = Quiz.score
		Quiz.score = 0
		get_tree().root.get_node("root").load_scene(end)
