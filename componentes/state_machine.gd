extends Node2D

@onready var character: Node2D = get_node("../generate_character")

enum State {
	parado,
	alegre,
	zangado
}

var current_state: State = State.alegre

func new_state() -> void:
	
	match current_state:
		State.parado:
			character.generate_character()
		
		State.alegre:
			character.generate_character()
		
		State.zangado:
			character.generate_character()
