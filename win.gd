extends Sprite2D

func _ready() -> void:
	visible = false

func _process(_delta: float) -> void:
	pass

func _on_grid_game_complete(winner, end_score) -> void:
	$Control/Label.text = winner + str(end_score)
	visible = true
