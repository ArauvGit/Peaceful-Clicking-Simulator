extends button_component 
@export var song: AudioStreamPlayer
var time_between_beats = Timer.new() 
var beat_window = 0.1
var sec_per_beat = 60.0 / 130.0
var miss_counter: int = 0

func _ready() -> void:
	button.connect("pressed", button_signal)
	timer()
func timer(): 
	add_child(time_between_beats)
func is_on_beat() -> bool:
	var pos: float = song.get_playback_position()
	var closest_beat: float = round(pos / sec_per_beat) * sec_per_beat
	print("Off by: ", snapped(pos - closest_beat, 0.001), "s")
	return abs(pos - closest_beat) <= beat_window 
func logic(): 
	if Input.is_action_just_pressed("button1"):
		button_signal()
	if is_on_beat(): 
		button.modulate = Color.RED
	else: 
		button.modulate = Color(1.0, 1.0, 1.0, 1.0)
func button_signal(): 
	print(miss_counter)
	if is_on_beat(): 
		button.update_score.emit(5)
		miss_counter = 0
	elif not is_on_beat(): 
		miss_counter += 1
		if miss_counter < 3:
			button.update_score.emit(1)
		else: 
			return
	
