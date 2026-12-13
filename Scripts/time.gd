extends Timer

signal send_score(value: int)
@export var time_text: RichTextLabel
@export var score_display: RichTextLabel
@export var button_container: HBoxContainer

var stage_values = {
	"STAGE1": [550, 60],
	"STAGE2": [2500, 45],
	"STAGE3": [5000, 35],
	"STAGE4": [10000, 25],
	"STAGE5": [15000, 20],
}

var stage_counter: int = 0
var time = int(time_left):
	set(value):
		if time != value:
			time = value
			create_tween().set_trans(Tween.TRANS_CUBIC).tween_property(
				time_text,
				"scale",
				Vector2(1.2, 1.2),
				0.1,
			)
			await get_tree().create_timer(0.1).timeout
			create_tween().set_trans(Tween.TRANS_CUBIC).tween_property(
				time_text,
				"scale",
				Vector2(1, 1),
				0.1,
			)


func _ready() -> void:
	start_timer(
		stage_values.values()[stage_counter][1]
	)
	manage_stages()


func _physics_process(delta: float) -> void:
	time = int(time_left)
	time_text.text = str(time)

func manage_stages():
	for item in button_container.get_children():
		item.visible = false
		item.process_mode = Node.PROCESS_MODE_DISABLED
	for i in range(stage_counter):
		var item = button_container.get_child(i)
		item.visible = true
		item.process_mode = Node.PROCESS_MODE_ALWAYS
func start_timer(start_time):
	stage_counter += 1
	start(start_time)
	send_score.emit(stage_values.values()[stage_counter][0])


func _on_timeout() -> void:
	#await get_tree().create_timer(1).timeout - replace with sum cool transition later
	met_requirements(score_display.score)

func met_requirements(value: int):
	if value < stage_values.values()[stage_counter][0]:
		print("lost heart")
		get_tree().reload_current_scene()
	else:
		start_timer(stage_values.values()[stage_counter][1])
		manage_stages()
