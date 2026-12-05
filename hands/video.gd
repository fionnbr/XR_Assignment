extends Node3D


@onready var player = $SubViewport/VideoStreamPlayer


func load(video: VideoStream):
	player.stream = video

func play():
	player.play()

func pause():
	player.paused = true
	
func resume():
	player.paused = false

func _ready() -> void:
	pass 


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass
