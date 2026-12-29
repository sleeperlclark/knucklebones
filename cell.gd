extends Sprite2D
signal die_placed

func _ready() -> void:
	$Control/cell_die.text = ""

func _process(_delta: float) -> void:
	pass

func update_cell():
	var result = get_node("../../../background/Control/die_result").text
	die_placed.emit()
	$Control/cell_die.text = result
