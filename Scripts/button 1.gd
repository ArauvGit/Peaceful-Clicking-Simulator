extends button_component 
signal just_pressed(happened: bool)
@export var spam_time_bar: ProgressBar
@export var spam_click_timer: Timer

func _ready() -> void:
	super._ready()
	spam_click_timer.connect("timeout", spam_click_timeout)
func _unhandled_input(event: InputEvent) -> void:
	if event.is_action_pressed("button1"): 
		button.pressed.emit()

func logic(): 
	var ratio = spam_click_timer.time_left / spam_click_timer.wait_time  
	var decimal_to_percent_multiplier = 100 
	spam_time_bar.value = ratio * decimal_to_percent_multiplier

func button_squish():
	button.shake_camera.emit(-1, 1)
	squish_tween()

func button_logic():
	click_count += 1 
	transition_states([5, 10, 25, 50]) #requirements to progress
	state_machine([1, 2, 5, 7])


func button_signal(): 
	spam_click_timer.start(0.2)
	just_pressed.emit(true)
	button_logic()
	button_squish()
	button.update_score.emit(1 + click_adder)

func spam_click_timeout(): 
	just_pressed.emit(false)
	click_count = 0
