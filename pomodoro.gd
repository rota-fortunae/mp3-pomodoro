extends Node

@export var work_minutes: int = 50
@export var break_minutes: int = 10
@export var debug: bool = true


var _is_running: bool = false
var _is_work: bool = true
var _remaining_time: float = float(work_minutes * 60)

var _clock_label: Label = null
var _break_indicator: AnimatedSprite2D = null

func _ready() -> void:
	var p = get_parent()
	if p:
		if p.has_node("TimerLabel"):
			_clock_label = p.get_node("TimerLabel")
		else:
			if debug: print("Pomodoro: TimerLabel not found")
		if p.has_node("BreakIndicator"):
			_break_indicator = p.get_node("BreakIndicator")
		else:
			if debug: print("Pomodoro: BreakIndicator not found")
	else:
		if debug: print("Pomodoro: parent not found")


	set_process(true)

	_update_pomodoro_labels()
	_break_indicator.pause()
	

func _on_timer_button_pressed() -> void:
	_is_running = not _is_running
	if not _is_running:
		_break_indicator.pause()
	else:
		_break_indicator.play()
	if debug:
		print("Pomodoro: running=", _is_running)

func _process(delta: float) -> void:
	if _is_running: 
		_remaining_time -= delta
		if _remaining_time < 7 and _remaining_time > 3 and not $Alarm.playing:
			$Alarm.volume_linear = clampf(Globals.audio_settings/100.0, 0.0, 1.0)
			$Alarm.play()
		if _remaining_time <=1:
			if not $Ding.playing:
				$Alarm.playing = false
				$Ding.volume_linear = clampf(Globals.audio_settings/100.0, 0.0, 1.0)
				$Ding.play()
		if _remaining_time <= 0:
			_is_work = not _is_work
			_remaining_time = float((work_minutes if _is_work else break_minutes) * 60)
			_update_pomodoro_labels()
		_update_clock()

func _update_clock() -> void:
	if _clock_label:
		var secs = int(max(_remaining_time, 0))
		var m = int(secs / 60)
		var s = secs % 60
		_clock_label.text = str(m) + ":" + ("%02d" % s)

func _update_pomodoro_labels() -> void:
	if _break_indicator:
		_break_indicator.animation = ("work" if _is_work else "break")
		_break_indicator.play()
		
	_remaining_time = float((work_minutes if _is_work else break_minutes) * 60)
	_update_clock()
	

func _on_settings_menu_timer_setting_changed() -> void:
	
	if not _is_running:
		_remaining_time = float(work_minutes * 60)
		_update_clock()
		#_update_pomodoro_labels()
