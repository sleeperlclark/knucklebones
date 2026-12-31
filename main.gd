extends Node
var turn = "p1"
var die_faces = [
	[1, load("res://die_1.png")],
	[2, load("res://die_2.png")],
	[3, load("res://die_3.png")],
	[4, load("res://die_4.png")],
	[5, load("res://die_5.png")],
	[6, load("res://die_6.png")]
]
var result

func _ready() -> void:
	roll_dice()

func roll_dice():
	result = randi_range(1, 6)
	$background/center_die.texture = die_faces[result-1][1]

func _on_die_placed() -> void:
	if turn == "p1":
		turn = "p2"
	else:
		turn = "p1"
	roll_dice()

func _on_check_opposing_cells(grid, column, value: Variant) -> void:
	var opp_grid
	if grid.name == "Grid":
		opp_grid = get_node("Grid2")
	else:
		opp_grid = get_node("Grid")
	
	var opp_cells = [
		get_node(opp_grid.name + "/" + column.name + "/cell1"),
		get_node(opp_grid.name + "/" + column.name + "/cell2"),
		get_node(opp_grid.name + "/" + column.name + "/cell3"),
		]
	for i in opp_cells:
		if i.cell_value == value:
			i.cell_value = ""
			if get_node(opp_grid.name + "/" + column.name).is_full:
				get_node(opp_grid.name + "/" + column.name).is_full = false
	
	restack_column(opp_grid, column, opp_cells)
	get_node(opp_grid.name + "/" + column.name).calculate_score()

func restack_column(opp_grid, column, cells):
	for i in range(0, 2):
		if cells[i].cell_value == "":
			cells[i].cell_value = cells[i+1].cell_value
			if cells[i+1].cell_value != "":
				cells[i].update_die(cells[i+1].cell_value)
			else:
				get_node(opp_grid.name + "/" + column.name + "/" + cells[i].name + "/" + "cell_die").texture = null
			cells[i+1].cell_value = ""
			get_node(opp_grid.name + "/" + column.name + "/" + cells[i+1].name + "/" + "cell_die").texture = null
	

func _on_restart() -> void:
	$WinBackground._ready()
	$Grid2.p1_score = 0
	$Grid2.p2_score = 0
	for i in $Grid2.get_children():
		i._ready()
		i.is_full = false
		for j in i.get_children():
			if j.has_method("_ready"):
				j._ready()
	$Grid.p1_score = 0
	$Grid.p2_score = 0
	for i in $Grid.get_children():
		i._ready()
		i.is_full = false
		for j in i.get_children():
			if j.has_method("_ready"):
				j._ready()
	turn = "p1"
	_ready()
