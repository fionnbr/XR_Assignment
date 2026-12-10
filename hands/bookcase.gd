extends CSGBox3D


var dvd_scene = preload("res://hands/dvd.tscn")

# defines how many shelves the bookcase has and how many books per shelf for placement
@export var shelves = 3
@export var bluray = 5

# the setup file that contains text and paths for each dvd's data
var setup = "res://assets/setup.json"

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	var x = -0.4
	var y = 0.25
	
	# json is parsed 
	var parsed = get_json(setup)
	
	
	var films = parsed.get("films", [])
	
	# films have an id 1-15 which is iterated after one is placed
	var id = 1
	
	for row in range(shelves):
		for col in range(bluray):
			var current_id = str(id) 
			
			# dvd is instantiated and added as a child of bookcase
			var dvd = dvd_scene.instantiate()
			
			add_child(dvd)
			
			# attributes are assigned data from the json with the same id
			dvd.id = current_id
			dvd.title = films[current_id]["name"]
			dvd.cover = films[current_id]["cover"]
			dvd.text1 = films[current_id]["text1"]
			dvd.text2 = films[current_id]["text2"]
			dvd.img1 = films[current_id]["img1"]
			dvd.img2 = films[current_id]["img2"]
			
			# dvd is placed inside of the bookcase at the right orientation
			var pos = Vector3(x, y, 0.1)
			dvd.position = pos
			
			# x position is moved down the shelf for next dvd
			x += 0.2
			
			#adapted from tank game for the colour of the cases
			var h = ((row * bluray) + col + col) / (float)(bluray * shelves)
			#
			var mesh = dvd.get_node("MeshInstance3D")
			
			var mat = StandardMaterial3D.new()
			mat.albedo_color = Color.from_hsv(h, 1, 1)
			mesh.material_override = mat
			
			# Name of dvd is added to the spine
			var text = dvd.get_node("spine")
			text.text = dvd.title
			#hack for the good the bad and the ugly, long title
			if id == 15:
				text.font_size = 2
			
			#applying the cover 
			var cover = dvd.get_node("cover")
			var img = load(dvd.cover) as Texture2D
			cover.texture = img
			
			#gets the height and width of the front face of the dvd
			var box := mesh.mesh as BoxMesh
			var face_w := box.size.z * mesh.scale.z as float
			var face_h := box.size.y * mesh.scale.y as float
			
			# shrinks the size of the cover until it can fit inside of the face of the dvd
			while img.get_width() * cover.pixel_size > face_w or img.get_height() * cover.pixel_size > face_h:
				cover.pixel_size /= 2.0
			
			# id is incremented to the next dvd
			id += 1
		
		# onto the next row, x pos is reset and y pos is lowered
		x = -0.4
		y -= 0.25
	
	pass

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass
	
# This function parses a json file	
func get_json(path:String) -> Dictionary:
	var file =FileAccess.open(path, FileAccess.READ)
	
	var content = file.get_as_text()
	file.close()
	
	var json = JSON.parse_string(content)
	
	return json
