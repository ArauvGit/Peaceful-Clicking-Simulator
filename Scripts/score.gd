extends RichTextLabel
@export var text_body: PackedScene
var text_indicator: RichTextLabel
var score: int = 0:
	set(new_val):
		if score != new_val:
			score = max(new_val, 0)
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	text = "Score: " + str(score)

func create_flying_text():
	var container = CanvasLayer.new()
	var text_body_node = text_body.instantiate()
	get_tree().root.add_child(container)
	container.add_child(text_body_node)
	text_indicator = text_body_node.get_child(0)

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass


func update_score(score_amount: int) -> void:
	score += score_amount
	if score_amount > 0:
		create_flying_text()
		text_indicator.text = "+" + str(score_amount)
		text_indicator.add_theme_font_size_override(
			"normal_font_size",
			clamp(
				score_amount / 3,
				randi_range(12, 16),
				randi_range(25, 40)
				)
			)
	text = "Score: " + str(score)
