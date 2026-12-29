extends Node2D
signal game_complete(end_score)
var end_score = 0

func _ready() -> void:
	pass

func _process(_delta: float) -> void:
	pass

func _on_column_check_fullness() -> void:
	if $column1.is_full and $column2.is_full and $column3.is_full:
		end_score += int(get_node("column1/Control/column_score").text)
		end_score += int(get_node("column2/Control/column_score").text)
		end_score += int(get_node("column3/Control/column_score").text)
		game_complete.emit(end_score)
