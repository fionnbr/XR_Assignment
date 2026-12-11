extends XRNode3D

var gesture:String
var current_dvd: XRToolsPickable = null

func _on_hand_pose_detector_pose_started(p_name: String):
	gesture = p_name
	$label.text = gesture
	
	#checks if user has done a thumbs up to drop the dvd now 
	if gesture == "ThumbsUp":
		Audio.sfx_boom() # added this because it seemed fun
		var explo = $"../../explosion" #the explosion CPUParticles3D node
		#Explosition is set at the pos and is set to emit
		explo.global_position = self.global_position
		explo.restart()
		drop_dvd()
		
	pass # Replace with function body.


func _on_hand_pose_detector_pose_ended(p_name: String) -> void:
	gesture = ""
	$label.text = "none"
	pass # Replace with function body.


func drop_dvd():
	var root = get_tree().root.get_node("root")
	
	#returns if user isn't holding a dvd
	if current_dvd == null:
		return
	
	#frees the dvd from the scene and returns the user to the bookcase
	current_dvd.queue_free()
	current_dvd = null
	root.load_scene(load("res://hands/learning.tscn") as PackedScene)  
	
