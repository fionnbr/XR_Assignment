extends XRToolsPickable

# These variables store information relevant to the movie
@export var id: String
@export var cover: String
@export var title: String
@export var model: String
@export var text1: String
@export var text2: String
@export var img1: String
@export var img2: String

# These variables store the dvds intitial placement in the shelf so it can return when dropped
var initial_transform
var intial_parent

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.

@export var gravity = 9.8

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	
	pass
