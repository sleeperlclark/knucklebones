extends Node

func _ready() -> void:
	roll_dice()

func _process(_delta: float) -> void:
	pass

func roll_dice():
	var result = randi_range(1, 6)
	$background/Control/die_result.text = str(result)
	print(result)

func _on_die_placed() -> void:
	roll_dice()
