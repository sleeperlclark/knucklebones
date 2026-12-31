extends Sprite2D
signal die_placed
var cell_value
var die_faces

func _ready() -> void:
	die_faces = $"../../..".die_faces
	$cell_die.texture = null
	cell_value = ""

func update_cell(value):
	die_placed.emit()
	cell_value = value
	update_die(value)

func update_die(value):
	$cell_die.texture = die_faces[int(value)-1][1]
