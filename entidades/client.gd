extends Node2D

var is_monster: bool
var type: String
var nivel: int 

func _cause_stress() -> int:
	return 2*nivel

func _ready() -> void:
	pass # Replace with function body.

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass
