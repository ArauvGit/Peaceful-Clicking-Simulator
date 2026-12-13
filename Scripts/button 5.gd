extends ButtonComponent

@export var cooldown_bar: ProgressBar
@export var beat_timer: Timer

var can_click: bool = false
var can_override: bool = false

func _unhandled_input(event: InputEvent) -> void:
	if event.is_action_pressed("button5"):
		button.pressed.emit()


func logic():
	super.logic()
	click_conditions()

func button_logic():
	click_count += 1
	transition_states([5, 15, 25, 35])
	state_machine([3, 5, 10, 20, 35])
func click_conditions():
	if beat_timer.time_left <= 0.1 or can_override == true:
		can_click = true
	else:
		can_click = false
func button_squish():
	if beat_timer.time_left == 0:
		button.shake_camera.emit(-4, 4)
		squish_tween()
func button_signal():
	if can_click:
		super.button_signal()
		button.update_score.emit(1 + click_adder)


func cooldown_timeout() -> void:
	beat_timer.start(120 / 150)
	can_override = true
	await get_tree().create_timer(0.1).timeout
	can_override = false
