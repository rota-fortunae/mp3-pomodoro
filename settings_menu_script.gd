extends Control

@onready var background: TextureRect = $background
@onready var settings: TextureRect = $settings
@onready var credits_button: TextureButton = $creditsButton
@onready var settings_button: TextureButton = $settingsButton
@onready var exit_button: TextureButton = $exitButton
@onready var green: Button = $green
@onready var pink: Button = $pink
@onready var red: Button = $red
@onready var black: Button = $black
@onready var yellow: Button = $yellow
@onready var blue: Button = $blue
@onready var audio_slider: HSlider = $audioSlider
@onready var credits: TextureRect = $credits

@onready var pigeon: Button = $pigeon
@onready var star: Button = $star
@onready var custom: Button = $custom
@onready var always_on_top: TextureButton = $always_on_top
@onready var charm_sprite: Sprite2D = $"../../Charm/CharmSprite"

const THEMES = {
	"green": "#0d0d0d,#003333,#0b6648,#439960,#89cc89,#eeffe6",
	"pink": "#61567d,#826a95,#a57fad,#c495bf,#dcacc9,#f4c4d4",
	"red": "#3a0000,#590000,#7c0300,#c02b18,#e04217,#f26d1f",
	"black": "#5E5E5E, #767676, #8F8F8F, #A8A8A8,#BEBEBE,#D4D4D4",
	"yellow": "#0e0705, #34140e, #653019, #ce812c, #e3ba66, #e7d99c",
	"blue": "#2a173b,#3f2c5f,#443f7b,#4c5c87,#69809e,#95c5ac",
}



# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	background.visible=true
	settings.visible=true
	credits_button.visible=true
	settings_button.visible=true
	exit_button.visible=true
	
	credits.visible=false

	apply_saved_settings()


# Puts the settings loaded by Globals back into the game and the menu.
func apply_saved_settings() -> void:
	# volume: just move the slider, Globals already holds the value
	audio_slider.set_value_no_signal(Globals.audio_settings)

	# colours: re-apply the saved ones and press the matching theme button
	if Globals.custom_colors.size() == 6:
		apply_colors(Globals.custom_colors)
		for theme in THEMES:
			if theme_colors(THEMES[theme]) == Globals.custom_colors:
				get_node(theme).button_pressed = true
			else:
				get_node(theme).button_pressed = false
	else:
		change_color(THEMES["pink"]) # the game's starting theme

	# charm
	if Globals.charm_path == "pigeon":
		_on_pigeon_pressed()
		pigeon.button_pressed = true
	elif Globals.charm_path != "star" and FileAccess.file_exists(Globals.charm_path):
		charm_sprite.texture = load("res://assets/blank_charm.png")
		_on_file_dialog_file_selected(Globals.charm_path)
		custom.button_pressed = true
	else:
		_on_star_pressed()
		star.button_pressed = true

	# always on top (this emits "toggled", which turns the flag on)
	always_on_top.button_pressed = Globals.on_top

	# window size
	if Globals.scale != 1.0:
		get_window().size = Vector2i(Vector2(base_window_size()) * Globals.scale)
		# the click-through area depends on the window size: redo it once resized
		await get_tree().process_frame
		$"../../../NonSettings".update_passthrough("SettingsClosed")

func base_window_size() -> Vector2i:
	return Vector2i(
		ProjectSettings.get_setting("display/window/size/window_width_override"),
		ProjectSettings.get_setting("display/window/size/window_height_override"))

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass

func change_color(newcolorstring):
	if newcolorstring == "":
		newcolorstring = THEMES["blue"]

	var colors = theme_colors(newcolorstring)
	apply_colors(colors)
	Globals.custom_colors = colors

# "#61567d, #826a95, ..." -> ["61567d", "826a95", ...], always in the same format
func theme_colors(colorstring: String) -> Array:
	var colors = []
	for c in colorstring.replace("#","").replace(" ","").split(","):
		colors.append(Color(c).to_html(false))
	return colors

func apply_colors(colors: Array) -> void:
	var names = ["newcolorone", "newcolortwo", "newcolorthree", "newcolorfour", "newcolorfive", "newcolorsix"]
	for i in range(6):
		RenderingServer.global_shader_parameter_set(names[i], Color(colors[i]))

func _on_green_pressed() -> void:
	change_color(THEMES["green"])

func _on_pink_pressed() -> void:
	change_color(THEMES["pink"])

func _on_red_pressed() -> void:
	change_color(THEMES["red"])
	
func _on_black_pressed() -> void:
	change_color(THEMES["black"])

func _on_yellow_pressed() -> void:
	change_color(THEMES["yellow"])

func _on_blue_pressed() -> void:
	change_color(THEMES["blue"])
	
func _on_settings_button_pressed() -> void:
	settings.visible=true
	exit_button.visible=true
	green.visible=true
	pink.visible=true
	red.visible=true
	black.visible=true
	yellow.visible=true
	blue.visible=true
	$audioSlider.visible = true
	$customTheme.visible = true
	$always_on_top.visible = true
	$Sprite2D.visible = true
	$resize_plus_button.visible = true
	$resize_minus_button.visible = true
	
	credits.visible=false
	credits_button.button_pressed = false
	pigeon.visible=true
	star.visible=true
	custom.visible=true
	
func _on_credits_button_pressed() -> void:
	settings.visible=false
	green.visible=false
	pink.visible=false
	red.visible=false
	black.visible=false
	yellow.visible=false
	blue.visible=false
	$audioSlider.visible = false
	pigeon.visible=false
	star.visible=false
	custom.visible=false
	$always_on_top.visible = false
	$Sprite2D.visible = false
	$resize_plus_button.visible = false
	$resize_minus_button.visible = false
	
	$customTheme.visible=false
	
	
	credits.visible=true
	settings_button.button_pressed = false

signal settings_exited

func _on_exit_button_pressed() -> void:
	
	$"../../Charm/CharmSprite".visible = true
	$"../../Cap".visible = true 
	visible = false
	settings_exited.emit()
	
	

func _on_pigeon_pressed() -> void:
	Globals.charm_path = "pigeon"
	$"../../Charm/CharmSprite".texture = load("res://assets/pigeon_charm.png")
	$"../../Charm/CharmSprite/CustomCharm".texture=load("res://assets/blank_imagecharm.png")

func _on_custom_pressed() -> void:
	$"../../Charm/CharmSprite".texture = load("res://assets/blank_charm.png")
	$FileDialog.visible=true #rest in file dialogue thing

	
	
func _on_star_pressed() -> void:
	Globals.charm_path = "star"
	$"../../Charm/CharmSprite".texture = load("res://assets/charm.png")
	$"../../Charm/CharmSprite/CustomCharm".texture=load("res://assets/blank_imagecharm.png")



func _on_file_dialog_file_selected(path: String) -> void:
	print(path)
	Globals.charm_path = path
	
	var customCharm: Sprite2D= $"../../Charm/CharmSprite/CustomCharm"
	#print(DirAccess.copy_absolute(path,"res://assets/user_input_charm."+path.get_extension()))
	
	
	var imageClass = Image.load_from_file(path)
	var charmTextu = ImageTexture.create_from_image(imageClass)
	
	customCharm.texture=charmTextu
	
	customCharm.scale=Vector2(30.0/charmTextu.get_height(), 30.0/charmTextu.get_height())
	#$"../../Charm/CharmSprite".visible=true
	customCharm.visible=true
	

signal timer_setting_changed

func _on_fiftyten_pressed() -> void:
	$"../../../Timer".work_minutes=50
	$"../../../Timer".break_minutes=10
	timer_setting_changed.emit()
	

func _on_twentyfivefive_pressed() -> void:
	$"../../../Timer".work_minutes=25
	$"../../../Timer".break_minutes=5
	timer_setting_changed.emit()

func _on_thirdsrule_pressed() -> void:
	$"../../../Timer".work_minutes=52
	$"../../../Timer".break_minutes=17
	timer_setting_changed.emit()


func _on_audio_slider_drag_ended(value_changed: bool) -> void:
	Globals.change_audio($audioSlider.value)


func _on_always_on_top_toggled(toggled_on: bool) -> void:
	Globals.on_top = toggled_on
	DisplayServer.window_set_flag(DisplayServer.WINDOW_FLAG_ALWAYS_ON_TOP, toggled_on)


func _on_resize_plus_button_pressed() -> void:
	#get_tree().root.content_scale_factor = get_tree().root.content_scale_factor * 1.1
	get_window().size = get_window().size * 1.1
	Globals.scale = float(get_window().size.x) / base_window_size().x
	
	

func _on_resize_minus_button_pressed() -> void:
	get_window().size = get_window().size * 0.9
	Globals.scale = float(get_window().size.x) / base_window_size().x
