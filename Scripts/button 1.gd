extends ButtonComponent
signal just_pressed(happened: bool)

@export var spam_time_bar: ProgressBar
@export var spam_click_timer: Timer


func _ready() -> void:
	super._ready()
	spam_click_timer.connect("timeout", spam_click_timeout)
func _unhandled_input(event: InputEvent) -> void:
	if event.is_action_pressed("button1"):
		button.pressed.emit()

func button_squish():
	button.shake_camera.emit(-3, 3)
	squish_tween()

func button_logic():
	print(click_adder)
	click_count += 1
	transition_states([30, 75, 125, 175]) # requirements to progress
	state_machine([1, 2, 3, 4])


func button_signal():
	spam_click_timer.start(0.3)
	just_pressed.emit(true)
	super.button_signal()
	button.update_score.emit(1 + click_adder)

func spam_click_timeout():
	just_pressed.emit(false)
	click_count = 0
	click_adder = 0
	state = PressedStates.BASIC
