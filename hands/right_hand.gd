extends Area3D


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	
	
	
	pass


@export var current: XRToolsPickable = null

func _on_body_entered(body: Node3D) -> void:
	if body is XRToolsPickable:
		
		var hand = get_parent().get_parent().get_parent()
		
		body.freeze = true 
		body.reparent(hand, true)
		
		body.global_position = hand.global_position

func _on_body_exited(body: Node3D) -> void:
	pass
