extends Node3D

var current

var menu = preload("res://hands/menu.tscn")
var learn = preload("res://hands/learning.tscn")
var quiz = preload("res://hands/quiz.tscn")
var display = preload("res://hands/movie_display.tscn")

@onready var content = $content

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	load_scene(menu)
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass



func load_scene(new_scene):
	
	
	if current != null:
		current.queue_free()
	
	var new = new_scene.instantiate()
	
	content.add_child(new)
		
	for child in content.get_children():
		if child != new:
			child.queue_free()
