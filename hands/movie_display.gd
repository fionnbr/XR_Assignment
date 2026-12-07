extends Node3D

var dvd:XRToolsPickable = null
@export var radius:float = 1.5
@export var elements = 6
@export var element_size = 0.1

var video = preload("res://hands/video.tscn") as PackedScene

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	#print(get_tree().current_scene.get_tree_string_pretty())
	var left = get_parent().get_parent().get_node("XROrigin3D").get_node("left")
	var right = get_parent().get_parent().get_node("XROrigin3D").get_node("right")
	
	if left.current_dvd != null:
		dvd = left.current_dvd
	elif right != null:
		dvd = right.current_dvd
	
		
#	@export var id: String
#@export var cover: String
#@export var title: String
#@export var model: String
#@export var text1: String
#@export var text2: String
#@export var img1: String
#@export var img2: String

	if dvd == null:
		return
	
	var theta = (PI * 2) / elements
	var show = null
	for i in range(elements):		
			var t = theta * i
			
			
			t += (theta * 0.5)
			
			var x = sin(t) * radius
			var z = cos(t) * radius
			
			if i == 1 or i == 4: 
				show = Sprite3D.new()
				
				show.position = Vector3(x, 0, z)
				
				show.look_at_from_position(show.position, Vector3.ZERO, Vector3.UP)
				show.rotate_y(PI)
				
				show.scale = Vector3(0.4,0.4,0.4)
				
				var img: Texture2D
				
				if i % 2 == 0:
					img = load(dvd.img1) as Texture2D
				else:
					img = load(dvd.img2) as Texture2D
				
				show.texture = img

				add_child(show)
			
			
			elif i == 2 or i == 5:
				show = Label3D.new()
				show.position = Vector3(x, 0, z)
				
				show.look_at_from_position(show.position, Vector3.ZERO, Vector3.UP)
				show.rotate_y(PI)
				
				if i % 2 == 0:
					show.text = dvd.text1
				else:
					show.text = dvd.text2

				add_child(show)
				
			elif i == 3 or i == 6:
				show = video.instantiate()
				
				show.position = Vector3(x, 0, z)
				show.look_at_from_position(show.position, Vector3.ZERO, Vector3.UP)
				show.rotate_y(PI)
				
				
				add_child(show)
				
				
				var vid = load("res://assets/dvd/vid/eraserhead_vid.ogv")
				
				show.load(vid)
				
	pass # Replace with function body.



# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass
