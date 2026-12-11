extends button_component
@export var time_progress_bar: ProgressBar
@export var cooldown: Timer
var pressed: bool = false


func _ready() -> void:
	super._ready()
	cooldown.start(cooldown.wait_time)

func _unhandled_input(event: InputEvent) -> void:
	if event.is_action_pressed("button3"):
		button.pressed.emit()

func logic():
	var ratio = cooldown.time_left / cooldown.wait_time
	var percent_multiplier = 100
	
	print(pressed)
	time_progress_bar.value = ratio * percent_multiplier

func button_squish():
	button.shake_camera.emit(-5, 5)
	squish_tween()


func button_logic():
	pressed = true
	click_count += 1
	if click_count <= 3:
		transition_states([1, 2, 3, 67])
		state_machine([15, 25, 40, 67])
	else:
		button.update_score.emit(-5)
func button_signal():
	if cooldown.time_left == 0:
		super.button_signal()
		button.update_score.emit(5 + click_adder)

func cooldown_timeout() -> void:
	await get_tree().create_timer(0.5).timeout
	if not pressed:
		button.update_score.emit(-100)
	cooldown.start(cooldown.wait_time)
