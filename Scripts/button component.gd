extends Node
class_name button_component
@onready var button: TextureButton = get_parent()
var score_increased: bool = false 

func _ready() -> void:
	button.connect("pressed", button_signal)
func _physics_process(delta: float) -> void: 
	logic()  
	
	
func logic():
	pass
func button_signal(): 
	pass
		
