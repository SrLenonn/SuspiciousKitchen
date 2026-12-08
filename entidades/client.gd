extends Node2D

@onready var character: Node2D = $generate_character
@onready var state: Node2D = $state_machine

func _ready() -> void:
	print("tipo: ", character.type)

func _process(delta: float) -> void:
	state.new_state()
	pass
