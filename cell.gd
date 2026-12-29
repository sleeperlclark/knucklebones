extends Sprite2D
signal die_placed

func _ready() -> void:
	$Control/cell_die.text = ""

func update_cell(value):
	die_placed.emit()
	$Control/cell_die.text = value
