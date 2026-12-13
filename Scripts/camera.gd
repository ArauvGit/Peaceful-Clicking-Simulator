extends Camera2D

@export var button_container: HBoxContainer

var val1 = 0
var val2 = 0
var random_variable = Vector2(
	randf_range(val1, val2), 
	randf_range(val1, val2)
	)


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	for item in button_container.get_children():
		if item is TextureButton: 
			item.connect("shake_camera", screen_shake)


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass



func screen_shake(value1: float, value2: float): 
	val1 = value1
	val2 = value2
	for i in range(5): 
		random_variable = Vector2(
			randf_range(value1, value2), 
			randf_range(value1, value2)
		)
		create_tween().tween_property(
			self,
			"offset",
			random_variable,
			0.08
		).set_trans(Tween.TRANS_SINE).set_ease(Tween.EASE_IN_OUT)
		value1 += 0.2
		value2 -= 0.2
		await get_tree().create_timer(0.08).timeout
	create_tween().tween_property(
		self, 
		"offset", 
		Vector2.ZERO, 
		0.2
	)
	value1 = val1
	value2 = val2
		



func update_score(score_amount: int) -> void:
	pass # Replace with function body.
