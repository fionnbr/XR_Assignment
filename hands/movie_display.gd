extends Node3D

var dvd:XRToolsPickable = null
@export var radius:float = 1.5
@export var elements = 8
@export var element_size = 0.1


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	
	var left = get_node("../XROrigin3D/left")
	var right = get_node("../XROrigin3D/right")
	
	#if left.current_dvd != null:
	#	dvd = left.current_dvd
	#elif right != null:
	#	dvd = right.current_dvd
	
	var theta = (PI * 2) / elements
	for i in range(elements):		
			var t = theta * i
			
			
			t += (theta * 0.5)
			
			var x = sin(t) * radius
			var z = cos(t) * radius
			
			var show = Label3D.new()
			#var brick = load("res://hands/bookcase.tscn").instantiate()
			show.position = Vector3(x, 0, z)
			
			#show.rotation = Vector3(0, t, 0)
			show.look_at_from_position(show.position, Vector3.ZERO, Vector3.UP)
			show.rotate_y(PI)
			
			show.text = "Hi hello hi"
			
			#var m = StandardMaterial3D.new()
			#var c = randf()
			#m.albedo_color = Color.from_hsv(c, 1, 1)
			#brick.get_node("MeshInstance3D").set_surface_override_material(0, m)
			add_child(show)
			
	pass # Replace with function body.



# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass
