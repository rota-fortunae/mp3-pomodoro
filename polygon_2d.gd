extends Polygon2D

var _region := PackedVector2Array()   # polygon in window pixel coords
var _passthrough := false
var _use_polling := OS.get_name() == "Windows"

func _ready() -> void:
	update_passthrough("SettingsClosed")

func update_passthrough(name: String) -> void:
	var xform: Transform2D = get_viewport().get_final_transform() * get_global_transform_with_canvas()

	var region := PackedVector2Array()
	var chosenPoly
	if name == "SettingsClosed":
		chosenPoly = polygon
	else:
		chosenPoly = $SettingsPoly.polygon
		
	for p in chosenPoly:
		region.append(xform * (p + offset))

	if _use_polling:
		_region = region
		get_window().mouse_passthrough_polygon = PackedVector2Array()  # make sure it's cleared
	else:
		get_window().mouse_passthrough_polygon = region

func _process(_delta: float) -> void:
	if not _use_polling:
		return

	var win := get_window()
	var mouse_in_window := Vector2(DisplayServer.mouse_get_position() - win.position)
	var should_pass := not Geometry2D.is_point_in_polygon(mouse_in_window, _region)

	if should_pass != _passthrough:
		_passthrough = should_pass
		win.set_flag(Window.FLAG_MOUSE_PASSTHROUGH, should_pass)
