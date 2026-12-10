extends button_component 
@export var time_progress_bar: ProgressBar
@export var cooldown: Timer

func _ready() -> void:
	super._ready()
	cooldown.start(cooldown.wait_time)

func _unhandled_input(event: InputEvent) -> void:
	if event.is_action_pressed("button3"): 
		button.pressed.emit()

func logic(): 
	var ratio = cooldown.time_left / cooldown.wait_time
	var percent_multiplier = 100 
	time_progress_bar.value = ratio * percent_multiplier


func cooldown_timeout() -> void:
	await get_tree().create_timer(0.5).timeout
	cooldown.start(cooldown.wait_time)
