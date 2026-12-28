extends Sprite2D
var default_texture = load("res://column.png")
var hover_texture = load("res://column_hover.png")

func _ready() -> void:
	texture = default_texture

func _process(_delta: float) -> void:
	pass

func _on_area_2d_mouse_entered() -> void:
	texture = hover_texture

func _on_area_2d_mouse_exited() -> void:
	texture = default_texture

func _on_area_2d_input_event(_viewport: Node, event: InputEvent, _shape_idx: int) -> void:
	if event.is_action_pressed("left_click"):
		if $cell1/Control/cell_die.text == "":
			$cell1.update_cell()
		elif $cell2/Control/cell_die.text == "":
			$cell2.update_cell()
		else:
			$cell3.update_cell()
