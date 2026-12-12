extends RigidBody2D
var random_x_pulse: float = randf_range(-100, 100)
var random_y_pulse: float = randf_range(-250, -450)

var random_x_coord: float = randf_range(10, 420)
var random_y_coord: float = randf_range(-50, 140)

func _ready() -> void:
	position = Vector2(random_x_coord, random_y_coord)
	propel(random_x_pulse, random_y_pulse)
	await get_tree().create_timer(2).timeout
	get_parent().queue_free()


func propel(x, y):
	apply_impulse(Vector2(x, y))
