extends Node

func _ready() -> void:
	roll_dice()

func roll_dice():
	var result = randi_range(1, 6)
	$background/Control/die_result.text = str(result)
	print(result)

func _on_die_placed() -> void:
	roll_dice()

func _on_check_opposing_cells(grid, column, value: Variant) -> void:
	if grid.name == "Grid":
		var opp_cells = [
			get_node("Grid2/" + column.name + "/cell1/Control/cell_die"),
			get_node("Grid2/" + column.name + "/cell2/Control/cell_die"),
			get_node("Grid2/" + column.name + "/cell3/Control/cell_die"),
			]
		for i in opp_cells:
			if i.text == value:
				i.text = ""
				get_node("Grid2/" + column.name).is_full = false
	if grid.name == "Grid2":
		var opp_cells = [
			get_node("Grid/" + column.name + "/cell1/Control/cell_die"),
			get_node("Grid/" + column.name + "/cell2/Control/cell_die"),
			get_node("Grid/" + column.name + "/cell3/Control/cell_die"),
			]
		for i in opp_cells:
			if i.text == value:
				i.text = ""
				if get_node("Grid/" + column.name).is_full:
					get_node("Grid/" + column.name).is_full = false
