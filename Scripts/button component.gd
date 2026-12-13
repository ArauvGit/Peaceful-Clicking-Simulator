extends Node
class_name ButtonComponent
@export var timer: Timer
@export var remaining_indicator: ProgressBar
@export var text_body: PackedScene
@export var sfx: AudioStreamPlayer
@onready var button: TextureButton = get_parent()
var text_indicator: RichTextLabel
var score_increased: bool = false
var can_change: bool = false
var click_count: int = 0
var click_adder: int = 0
var score_can_increase = false

enum PressedStates {
	BASIC,
	NICE,
	WOW,
	OUTSTANDING,
	DIABOLICAL,
}

var state = PressedStates.BASIC:
	set(value):
		if state != value:
			state = value
			score_can_increase = true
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
	var container = CanvasLayer.new()
	var text_body_node = text_body.instantiate()
	get_tree().root.add_child(container)
	container.add_child(text_body_node)
	text_body_node.position = Vector2(0, 0)
	text_indicator = text_body_node.get_child(0)
	text_indicator.bbcode_enabled = true
	text_indicator.add_theme_font_size_override("normal_font_size", 50)
	match state:
		PressedStates.NICE:
			text_indicator.text = "[color=yellow]NICE[/color]"
		PressedStates.WOW:
			text_indicator.text = "[color=yellow]WOW![/color]"
		PressedStates.OUTSTANDING:
			text_indicator.text = "[color=yellow]OUTSTANDING!!![/color]"
		PressedStates.DIABOLICAL:
			text_indicator.text = "[color=yellow]DIABOLICAL!!!!![/color]"
		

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
			state = PressedStates.BASIC
		var x when x >= reqs[0] and x < reqs[1]:
			state = PressedStates.NICE
		var x when x >= reqs[1] and x < reqs[2]:
			state = PressedStates.WOW
		var x when x >= reqs[2] and x < reqs[3]:
			state = PressedStates.OUTSTANDING
		var x when x >= reqs[3]:
			state = PressedStates.DIABOLICAL
			  

func state_machine(click_adds_container: Array):
	match state:
		PressedStates.NICE:
			if score_can_increase:
				click_adder += click_adds_container[0]
				score_can_increase = false
		PressedStates.WOW:
			if score_can_increase:
				click_adder += click_adds_container[1]
				score_can_increase = false
		PressedStates.OUTSTANDING:
			if score_can_increase:
				click_adder += click_adds_container[2]
				score_can_increase = false
		PressedStates.DIABOLICAL:
			if score_can_increase:
				click_adder += click_adds_container[3]
				score_can_increase = false
		
	
func spam_click_timeout():
	click_count = 0
