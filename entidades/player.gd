extends Node2D
class_name player

var stress: int
var inventory: Array[Resource] = []

func _take_stress(amount: int) -> void:
	stress -= amount

func _ready() -> void:
	stress = 10

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass
