extends Node

const SETTINGS_PATH = "user://settings.cfg"

@onready var audio_settings = 100
@onready var custom_colors = []
@onready var charm_path = "star"
@onready var on_top = false
@onready var scale = 1.0

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	load_settings()


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass

func _notification(what: int) -> void:
	if what == NOTIFICATION_WM_CLOSE_REQUEST:
		save_settings()

func _exit_tree() -> void:
	save_settings()

func save_settings() -> void:
	var config = ConfigFile.new()
	config.set_value("settings", "audio_settings", audio_settings)
	config.set_value("settings", "custom_colors", custom_colors)
	config.set_value("settings", "charm_path", charm_path)
	config.set_value("settings", "on_top", on_top)
	config.set_value("settings", "scale", scale)
	var err = config.save(SETTINGS_PATH)
	if err != OK:
		print("Could not save settings: ", error_string(err))

func load_settings() -> void:
	var config = ConfigFile.new()
	if config.load(SETTINGS_PATH) != OK:
		return #first launch
	audio_settings = config.get_value("settings", "audio_settings", audio_settings)
	custom_colors = config.get_value("settings", "custom_colors", custom_colors)
	charm_path = config.get_value("settings", "charm_path", charm_path)
	on_top = config.get_value("settings", "on_top", on_top)
	scale = config.get_value("settings", "scale", scale)

func change_audio(num):
	audio_settings = int(num)
	print(audio_settings)
