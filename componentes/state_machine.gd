extends Node2D

@onready var character: Node2D = get_node("../generate_character")
@onready var pedido: Resource = preload("res://entidades/receitas_base.gd")

enum State {
	parado,
	alegre,
	zangado
}

var current_state: State = State.parado

func avaliar_intolerancia(type:String):
	if character.type == "vampiro":
		return IgredientesStatus.Intolerancias.Alho
	if character.type == "zombie":
		return IgredientesStatus.Intolerancias.Prata
	if character.type == "lobisomem":
		return IgredientesStatus.Intolerancias.Leite
	if character.type == "humano":
		return -1
	return -1

func avaliar_receita(receita: Receitas):
	var intolerancia = avaliar_intolerancia(character.type)
	
	if intolerancia != -1:
		if receita.verificar_intolerancia(intolerancia):
			current_state = State.zangado
		return
		
	var qualidade = receita.get_qualidade_fuzzy()
	
	if qualidade["bom"] > qualidade["ruim"]:
		current_state = State.alegre
	else:
		current_state = State.zangado
		
func new_state() -> void:
	
	match current_state:
		State.parado:
			character.generate_character()
		
		State.alegre:
			character.generate_character()
		
		State.zangado:
			character.generate_character()
