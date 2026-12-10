extends button_component 
@export var remaining_indicator: ProgressBar
@export var timer: Timer 
var click_multiplier = 1

func _ready() -> void:
	super._ready()
	timer.start(timer.wait_time)

func _unhandled_input(event: InputEvent) -> void:
	if event.is_action_pressed("button2"): 
		button.pressed.emit()

func logic():
	print("hello")
	var ratio = timer.time_left / timer.wait_time
	var decimal_to_percent_multiplier = 100
	remaining_indicator.value = ratio * decimal_to_percent_multiplier



func button_logic():
	click_count += 1  
	transition_states([1, 3, 5, 7])
	state_machine([5, 10, 15, 30, 40])
func button_squish():
	button.shake_camera.emit(-3, 3)
	squish_tween()

func button_signal(): 
	if timer.time_left == 0:
		super.button_signal()
		button.update_score.emit(3 + click_adder * click_multiplier)
func timeout(): 
	await get_tree().create_timer(1).timeout
	timer.start(3)
	


func button1_just_pressed(happened: bool) -> void:
	if happened: 
		click_multiplier = 1.5
	else: 
		click_multiplier = 1
