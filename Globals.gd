extends Node

@onready var audio_settings = 100

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	print("hi")
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass
	
func change_audio(num):
	audio_settings = int(num)
	print(audio_settings)
