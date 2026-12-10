extends Node
class_name button_component
@onready var button: TextureButton = get_parent() 
@onready var spam_click_timer: Timer = get_child(0)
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
	spam_click_timer.connect("timeout", spam_click_timeout)
func _physics_process(delta: float) -> void: 
	logic()  
	
	
func logic():
	pass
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

func button_squish(): 
	button.shake_camera.emit()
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

func button_signal(): 
	pass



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

		
		
