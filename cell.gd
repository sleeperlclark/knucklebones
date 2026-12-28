extends Sprite2D

func _ready() -> void:
	$Control/cell_die.text = ""

func _process(_delta: float) -> void:
	pass

func update_cell():
	$Control/cell_die.text = "Y"
