extends Polygon2D

func _ready() -> void:
	update_passthrough()

func update_passthrough() -> void:
	var xform: Transform2D = get_viewport().get_final_transform() * get_global_transform_with_canvas()

	var region := PackedVector2Array()
	for p in polygon:
		region.append(xform * (p + offset))

	get_window().mouse_passthrough_polygon = region
