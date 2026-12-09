extends Node2D


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	update_passthrough()

func update_passthrough() -> void:
	
	DisplayServer.window_set_mouse_passthrough($Polygon2D.polygon)


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass
