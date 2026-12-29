extends Node2D
signal game_complete(winner, end_score)
var p1_score = 0
var p2_score = 0
var end_score
var winner

func _ready() -> void:
	pass

func _process(_delta: float) -> void:
	pass

func _on_column_check_fullness() -> void:
	if $column1.is_full and $column2.is_full and $column3.is_full:
		var p1 = [
			get_node("../Grid/column1/Control/column_score").text,
			get_node("../Grid/column2/Control/column_score").text,
			get_node("../Grid/column3/Control/column_score").text
		]
		var p2 = [
			get_node("../Grid2/column1/Control/column_score").text,
			get_node("../Grid2/column2/Control/column_score").text,
			get_node("../Grid2/column3/Control/column_score").text
		]
		for i in p1:
			p1_score += int(i)
		for i in p2:
			p2_score += int(i)
		if p1_score > p2_score:
			winner = "P1: "
			end_score = p1_score
		elif p2_score > p1_score:
			winner = "P2: "
			end_score = p2_score
		else:
			winner = "TIE: "
			end_score = 0
		game_complete.emit(winner, end_score)
