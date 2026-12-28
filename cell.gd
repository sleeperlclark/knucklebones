extends Sprite2D
var default_texture = load("res://cell.png")
var hover_texture = load("res://cell_hover.png")

func _ready() -> void:
	self.texture = default_texture
	$Control/cell_die.text = ""

func _process(_delta: float) -> void:
	pass

func _on_area_2d_mouse_entered() -> void:
	self.texture = hover_texture

func _on_area_2d_mouse_exited() -> void:
	self.texture = default_texture

func _on_area_2d_input_event(_viewport: Node, event: InputEvent, _shape_idx: int) -> void:
	if event.is_action("left_click"):
		$Control/cell_die.text = "Y"
