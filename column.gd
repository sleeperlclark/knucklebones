extends Sprite2D
signal check_fullness
var default_texture = load("res://column.png")
var hover_texture = load("res://column_hover.png")
var is_full = false

func _ready() -> void:
	texture = default_texture
	$Control/column_score.text = "0"

func _process(_delta: float) -> void:
	pass

func _on_area_2d_mouse_entered() -> void:
	if not is_full:
		texture = hover_texture

func _on_area_2d_mouse_exited() -> void:
	texture = default_texture

func _on_area_2d_input_event(_viewport: Node, event: InputEvent, _shape_idx: int) -> void:
	if event.is_action_pressed("left_click") and not is_full:
		if $cell1/Control/cell_die.text == "":
			$cell1.update_cell()
		elif $cell2/Control/cell_die.text == "":
			$cell2.update_cell()
		else:
			$cell3.update_cell()
			texture = default_texture
			is_full = true
		calculate_score()
		emit_signal("check_fullness")

func calculate_score():
	var values = [get_node("cell1/Control/cell_die").text, get_node("cell2/Control/cell_die").text, get_node("cell3/Control/cell_die").text]
	var total = 0
	for i in values:
		if i == "":
			total += 0
		else:
			total += int(i)
	$Control/column_score.text = str(total)
