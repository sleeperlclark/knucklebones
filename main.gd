extends Node

func _ready() -> void:
	roll_dice()

func roll_dice():
	var result = randi_range(1, 6)
	$background/Control/die_result.text = str(result)
	print(result)

func _on_die_placed() -> void:
	roll_dice()

func _on_check_opposing_cells(grid, value: Variant) -> void:
	if grid.name == "Grid":
		print("opposing grid: p2")
	else:
		print("opposing grid: p1")
