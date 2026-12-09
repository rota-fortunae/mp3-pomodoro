extends AudioStreamPlayer


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass 


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass


func _on_timer_button_pressed() -> void:
	volume_linear = clampf(Globals.audio_settings/ 100.0, 0.0, 1.0)
	play()


func _on_settings_button_pressed() -> void:
	volume_linear = clampf(Globals.audio_settings/ 100.0, 0.0, 1.0)
	play()


func _on_fiftyten_pressed() -> void:
	volume_linear = clampf(Globals.audio_settings/ 100.0, 0.0, 1.0)
	play()


func _on_twentyfivefive_pressed() -> void:
	volume_linear = clampf(Globals.audio_settings/ 100.0, 0.0, 1.0)
	play()


func _on_thirdsrule_pressed() -> void:
	volume_linear = clampf(Globals.audio_settings/ 100.0, 0.0, 1.0)
	play()


func _on_credits_button_pressed() -> void:
	volume_linear = clampf(Globals.audio_settings/ 100.0, 0.0, 1.0)
	play()


func _on_exit_button_pressed() -> void:
	volume_linear = clampf(Globals.audio_settings/ 100.0, 0.0, 1.0)
	play()


func _on_pigeon_pressed() -> void:
	volume_linear = clampf(Globals.audio_settings/ 100.0, 0.0, 1.0)
	play()


func _on_custom_pressed() -> void:
	volume_linear = clampf(Globals.audio_settings/ 100.0, 0.0, 1.0)
	play()


func _on_star_pressed() -> void:
	volume_linear = clampf(Globals.audio_settings/ 100.0, 0.0, 1.0)
	play()


func _on_green_pressed() -> void:
	volume_linear = clampf(Globals.audio_settings/ 100.0, 0.0, 1.0)
	play()


func _on_pink_pressed() -> void:
	volume_linear = clampf(Globals.audio_settings/ 100.0, 0.0, 1.0)
	play()


func _on_red_pressed() -> void:
	volume_linear = clampf(Globals.audio_settings/ 100.0, 0.0, 1.0)
	play()


func _on_black_pressed() -> void:
	volume_linear = clampf(Globals.audio_settings/ 100.0, 0.0, 1.0)
	play()


func _on_yellow_pressed() -> void:
	volume_linear = clampf(Globals.audio_settings/ 100.0, 0.0, 1.0)
	play()


func _on_blue_pressed() -> void:
	volume_linear = clampf(Globals.audio_settings/ 100.0, 0.0, 1.0)
	play()


func _on_audio_slider_drag_started() -> void:
	volume_linear = clampf(Globals.audio_settings/ 100.0, 0.0, 1.0)
	play()


func _on_exit_color_picker_pressed() -> void:
	volume_linear = clampf(Globals.audio_settings/ 100.0, 0.0, 1.0)
	play()
