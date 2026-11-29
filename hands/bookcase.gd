extends CSGBox3D


var dvd_scene = preload("res://hands/dvd.tscn")

@export var shelves = 3
@export var bluray = 5



# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	var x = -0.4
	var y = 0.25
	
	for row in range(shelves):
		for col in range(bluray):
			var dvd = dvd_scene.instantiate()
			
			add_child(dvd)

			var pos = Vector3(x, y, 0.1)
			dvd.position = pos
			
			x += 0.2
			
			#adapted from tank game for the colour of the cases
			var h = ((row * bluray) + col + col) / (float)(bluray * shelves)
			#set operation subtraction
			#shader
			#add one here to do the metadata for name like id 1 or smth
			var mesh = dvd.get_node("MeshInstance3D")
			
			var mat = StandardMaterial3D.new()
			mat.albedo_color = Color.from_hsv(h, 1, 1)
			mesh.material_override = mat
			
			var text = dvd.get_node("spine")
			text.text = "Lorem"
			
			var cover = dvd.get_node("cover")
			var img = load("res://assets/dvd/covers/film1.jpg") as Texture2D
			cover.texture = img
			
		x = -0.4
		y -= 0.25
	
	pass
#for row in range(rows):
#		for col in range(cols):
#			var brick = brick_scene.instantiate()
#			brick.name = "brick"
#			add_child(brick)
#
#			var pos = Vector3(col, row, 0)
#			brick.position = pos
#			
#			var m = StandardMaterial3D.new()
#			var h = ((row * cols) + col) / (float)(rows * cols)
#			set operation subtraction
#			shader
#			add one here to do the metadata for name like id 1 or smth
#			m.albedo_color = Color.from_hsv(h, 1, 1)
#			var mesh:MeshInstance3D = brick.get_node("MeshInstance3D")
#			mesh.set_surface_override_material(0, m)
#
# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass
