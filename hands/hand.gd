extends XRNode3D

var gesture:String
var current_dvd: XRToolsPickable = null

func _on_hand_pose_detector_pose_started(p_name: String):
	gesture = p_name
	$label.text = gesture
	
	if gesture == "ThumbsUp":
		drop_dvd()
		
	pass # Replace with function body.


func _on_hand_pose_detector_pose_ended(p_name: String) -> void:
	gesture = ""
	$label.text = "none"
	pass # Replace with function body.


func drop_dvd():
	var root = get_tree().root.get_node("root")
	
	if current_dvd == null:
		return
	
	var dvd = current_dvd
	current_dvd = null
	
	root.load_scene(load("res://hands/learning.tscn") as PackedScene)  
	
	dvd.reparent(dvd.intial_parent, true)
	dvd.global_transform = dvd.initial_transform
	
	dvd.freeze = false
	dvd.angular_velocity = Vector3.ZERO
	dvd.linear_velocity = Vector3.ZERO
	
