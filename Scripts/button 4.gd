extends button_component

@export var cooldown: Timer
@export var display_bar: ProgressBar
var click_requirement: int = 0
var met_requirement: bool = false
var above_requirement: bool = false
func _unhandled_input(event: InputEvent) -> void:
	if event.is_action_pressed("button4"):
		button.pressed.emit()

func button_squish():
	button.shake_camera.emit(-5, 5)
	squish_tween()

func button_logic():
	click_count += 1
	if click_count == click_requirement:
		met_requirement = true 
	elif click_count > click_requirement: 
		above_requirement = true
	transition_states([1, 3, 5, 10]) # requirements to progress
	state_machine([20, 50, 100, 150])

func button_signal():
	button_logic()
	button_squish()
	if not above_requirement: 
		button.update_score.emit(10 + click_adder)

func logic():
	var ratio = cooldown.time_left / cooldown.wait_time
	var decimal_to_percent_multiplier = 100
	display_bar.value = ratio * decimal_to_percent_multiplier


func cooldown_timeout() -> void:
	await get_tree().create_timer(5).timeout
	if not above_requirement:
		if not met_requirement:
			button.update_score.emit(-250)
		else:
			met_requirement = false 
	else: 
			button.update_score.emit(-500)
			above_requirement = false
	match click_requirement:
		1:
			click_requirement = 2
		2:
			click_requirement = 1
	cooldown.start(cooldown.wait_time)
