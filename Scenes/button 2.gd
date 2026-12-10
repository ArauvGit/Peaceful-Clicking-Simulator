extends button_component 
@export var remaining_indicator: ProgressBar
var timer = Timer.new() 
var click_multiplier = 1

func _ready() -> void:
	button.connect("pressed", button_signal) 
	add_child(timer)
	timer.start(3)
	timer.one_shot = true
	timer.connect("timeout", timeout)
func logic():
	var ratio = timer.time_left / timer.wait_time
	var decimal_to_percent_multiplier = 100
	remaining_indicator.value = ratio * decimal_to_percent_multiplier



func button_logic():
	click_count += 1  
	transition_states([2, 5, 10, 25])
	state_machine([5, 10, 15, 30, 40])


func button_signal(): 
	if timer.time_left == 0:
		button_logic()
		button_squish()
		button.update_score.emit(3 + click_adder * click_multiplier)
func timeout(): 
	await get_tree().create_timer(0.5).timeout
	timer.start(3)
	


func button1_just_pressed(happened: bool) -> void:
	if happened: 
		button.modulate = Color(0.76, 0.0, 0.0, 0.435)
		click_multiplier = 1.5
	else: 
		button.modulate = Color("ff0000")
		click_multiplier = 1
