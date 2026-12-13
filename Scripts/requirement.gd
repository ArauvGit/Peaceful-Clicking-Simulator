extends Label
var requirement_num: int = 0


func update_score(score_amount: int) -> void:
	requirement_num -= score_amount
	requirement_num = max(requirement_num, 0)
	text = str(requirement_num)

func _on_cooldown_send_score(value: int) -> void:
	requirement_num = value
	text = str(requirement_num)
