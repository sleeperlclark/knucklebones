extends Sprite2D

func _ready() -> void:
	visible = false

func _process(_delta: float) -> void:
	pass

func _on_grid_game_complete(end_score) -> void:
	$Control/Label.text = str(end_score)
	visible = true
