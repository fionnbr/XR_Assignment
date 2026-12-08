extends Area3D


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	
	
	
	pass



func _on_body_entered(body: Node3D) -> void:
	if body is XRToolsPickable :
		var hand = get_parent().get_parent().get_parent().get_parent().get_parent()
		var root = get_tree().root.get_node("root")
		
		
		if hand.current_dvd != null:
			return 
		
		hand.current_dvd = body
		body.freeze = true 
		body.reparent(hand, true)
		body.global_position = hand.global_position + hand.global_transform.basis.z * 0.1
		
		
		
		
		root.load_scene(load("res://hands/movie_display.tscn") as PackedScene) 
		
