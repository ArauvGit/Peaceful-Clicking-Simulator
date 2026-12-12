extends Node
class_name button_component
@export var timer: Timer
@export var remaining_indicator: ProgressBar

@export var sfx: AudioStreamPlayer
@onready var button: TextureButton = get_parent()
var text_indicator = load("res://Scenes/text_indicator.tscn")
var score_increased: bool = false
var can_change: bool = false
var click_count: int = 0
var click_adder: int = 0

enum pressed_states {
	BASIC,
	NICE,
	WOW,
	OUTSTANDING,
	DIABOLICAL,
}

var state = pressed_states.BASIC:
	set(value):
		if state != value:
			state = value
			send_message()


func _ready() -> void:
	button.connect("pressed", button_signal)
func _physics_process(delta: float) -> void:
	logic()
	
func logic():
	var ratio = timer.time_left / timer.wait_time
	var decimal_to_percent_multiplier = 100
	remaining_indicator.value = ratio * decimal_to_percent_multiplier

func send_message():
	match state:
		pressed_states.NICE:
			print("NICE")
		pressed_states.WOW:
			print("WOW!")
		pressed_states.OUTSTANDING:
			print("OUTSTANDING!!!")
		pressed_states.DIABOLICAL:
			print("DIABOLICAL!!!!!")
		

func button_logic():
	pass

func squish_tween():
	get_tree().create_tween().tween_property(
		button,
		"scale",
		Vector2(0.5, 0.5),
		0.1
	)
	get_tree().create_tween().tween_property(
		button,
		"scale",
		Vector2(1, 1),
		0.1
	)

func button_squish():
	pass

func button_signal():
	sfx.pitch_scale = randf_range(0.3, 0.6)
	sfx.play(0)
	button_logic()
	button_squish()


func transition_states(reqs: Array):
	match click_count:
		var x when x < reqs[0]:
			state = pressed_states.BASIC
		var x when x >= reqs[0] and x < reqs[1]:
			state = pressed_states.NICE
		var x when x >= reqs[1] and x < reqs[2]:
			state = pressed_states.WOW
		var x when x >= reqs[2] and x < reqs[3]:
			state = pressed_states.OUTSTANDING
		var x when x >= reqs[3]:
			state = pressed_states.DIABOLICAL
			  

func state_machine(click_adds_container: Array):
	match state:
		pressed_states.NICE:
			click_adder += click_adds_container[0]
		pressed_states.WOW:
			click_adder += click_adds_container[1]
		pressed_states.OUTSTANDING:
			click_adder += click_adds_container[2]
		pressed_states.DIABOLICAL:
			click_adder += click_adds_container[3]
		
	
func spam_click_timeout():
	click_count = 0
