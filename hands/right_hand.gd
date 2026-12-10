extends Area3D


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	
	
	
	pass



func _on_body_entered(body: Node3D) -> void:
	if body is XRToolsPickable :
		# the hand model
		var hand = get_parent().get_parent().get_parent().get_parent().get_parent()
		#root
		var root = get_tree().root.get_node("root")
		
		# if there is no held dvd it returns
		if hand.current_dvd != null:
			return 
		
		hand.current_dvd = body # the dvd that has entred the area of the index finger is set to be the current
		body.freeze = true # it is frozen so it cant move
		body.reparent(hand, true) #assigned as the child of the hand
		body.global_position = hand.global_position + hand.global_transform.basis.z * 0.1 # placed on the hand with an offset in the z axis
		
		
		
		
		root.load_scene(load("res://hands/movie_display.tscn") as PackedScene) 
		
