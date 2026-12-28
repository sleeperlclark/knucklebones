extends Node

func _ready() -> void:
	roll_dice()

func _process(_delta: float) -> void:
	pass

func roll_dice():
	print(randi_range(1, 6))
