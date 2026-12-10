extends Camera2D

@export var button_container: HBoxContainer

var val1 = -1
var val2 = 1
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



func screen_shake(): 
	for i in range(5): 
		random_variable = Vector2(
			randf_range(val1, val2), 
			randf_range(val1, val2)
		)
		create_tween().tween_property(
			self,
			"offset",
			random_variable,
			0.08
		).set_trans(Tween.TRANS_SINE).set_ease(Tween.EASE_IN_OUT)
		val1 += 0.2
		val2 -= 0.2
		await get_tree().create_timer(0.08).timeout
	create_tween().tween_property(
		self, 
		"offset", 
		Vector2.ZERO, 
		0.2
	)
	val1 = -2
	val2 = 2
		
