extends Node3D

var current

var menu = preload("res://hands/menu.tscn")
var learn = preload("res://hands/learning.tscn")
var quiz = preload("res://hands/quiz.tscn")


@onready var content = $content

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	load(menu)
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass
