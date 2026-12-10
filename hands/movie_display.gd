extends Node3D

var dvd:XRToolsPickable = null # dvd to be displayed 
@export var radius:float = 2 # radius around the user that 
@export var elements = 4 # elements that are being displayed 
@export var element_size = 0.1


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	
	var left = get_parent().get_parent().get_node("XROrigin3D").get_node("left")
	var right = get_parent().get_parent().get_node("XROrigin3D").get_node("right")
	
	# checks for a dvd being held in the right hand or left hand
	if left.current_dvd != null:
		dvd = left.current_dvd
	elif right != null:
		dvd = right.current_dvd
	
	
	# returns if there is no current dvd	
	if dvd == null:
		return
	
	# adapted from the tower scene in Tank Game
	var theta = (PI * 2) / elements
	var show = null
	for i in range(elements):		
			var t = theta * i
			
			
			t += (theta * 0.5)
			
			var x = sin(t) * radius
			var z = cos(t) * radius
			
			# 2 image elements in the circle
			if i == 1 or i == 3: 
				#new spirte is created
				show = Sprite3D.new()
				
				# the prite is given its position in the circle and made to face the user
				show.position = Vector3(x, 0, z)
				
				show.look_at_from_position(show.position, Vector3.ZERO, Vector3.UP)
				show.rotate_y(PI)
				
				show.scale = Vector3(0.4,0.4,0.4)
				
				var img: Texture2D
				
				# loads either the first or second image for the film based on i's value
				if i == 1:
					img = load(dvd.img1) as Texture2D
				else:
					img = load(dvd.img2) as Texture2D
				
				
				show.texture = img
				add_child(show) # image is added to the scene
			
			# 2 text elements in the circle
			elif i == 0 or i == 2:
				# a new label is created, given its postion and made to face the user
				show = Label3D.new()
				show.position = Vector3(x, 0, z)
				
				show.look_at_from_position(show.position, Vector3.ZERO, Vector3.UP)
				show.rotate_y(PI)
				
				# picks one of the 2 text strings for a given film
				if i == 2:
					show.text = dvd.text1
				else:
					show.text = dvd.text2
				
				# sets font and outline size
				show.font_size = 12
				show.outline_size = 12
				add_child(show)
				
	pass # Replace with function body.



# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass
