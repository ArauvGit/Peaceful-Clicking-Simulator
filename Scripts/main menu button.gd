extends Button
@export var root: PackedScene


func _pressed() -> void:
	get_tree().change_scene_to_packed(root)
