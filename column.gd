extends Sprite2D
signal check_fullness()
signal check_opposing_cells(grid, column, value)
var default_texture = load("res://column.png")
var hover_texture = load("res://column_hover.png")
var is_full = false

func _ready() -> void:
	texture = default_texture
	$Control/column_score.text = "0"

func get_grid():
	return $Area2D.get_parent().get_parent().name

func _on_area_2d_mouse_entered() -> void:
	var grid = get_grid()
	if not is_full and ((grid == "Grid" and $"../..".turn == "p1") or (grid == "Grid2" and $"../..".turn == "p2")):
		texture = hover_texture

func _on_area_2d_mouse_exited() -> void:
	texture = default_texture

func _on_area_2d_input_event(_viewport: Node, event: InputEvent, _shape_idx: int) -> void:
	if event.is_action_pressed("left_click") and not is_full:
		var grid = get_grid()
		if (grid == "Grid" and $"../..".turn == "p1") or (grid == "Grid2" and $"../..".turn == "p2"):
			var value = $"../../background/Control/die_result".text
			if $cell1/Control/cell_die.text == "":
				change_cells(get_node("cell1"), value)
			elif $cell2/Control/cell_die.text == "":
				change_cells(get_node("cell2"), value)
			else:
				change_cells(get_node("cell3"), value)
				texture = default_texture
				is_full = true
			calculate_score()
			check_fullness.emit()

func change_cells(current_cell, value):
	current_cell.update_cell(value)
	check_opposing_cells.emit(get_parent(), current_cell.get_parent(), value)

func calculate_score():
	var values = [
		get_node("cell1/Control/cell_die").text,
		get_node("cell2/Control/cell_die").text,
		get_node("cell3/Control/cell_die").text
	]
	var total = 0
	for i in values:
		if i == "":
			total += 0
		else:
			total += int(i)
	$Control/column_score.text = str(total)
