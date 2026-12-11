extends RichTextLabel
var score: int = 0: 
	set(new_val): 
		if score != new_val:
			score = max(new_val, 0)
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	text = "Score: " + str(score)


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass


func update_score(score_amount: int) -> void:
	score += score_amount
	text = "Score: " + str(score)
