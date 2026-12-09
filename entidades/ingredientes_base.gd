extends Resource
class_name IgredientesStatus

enum Intolerancias {Alho, Mel, Leite, Nada}

@export var nome: String = ""
@export var sprite: Texture2D
@export var nivel_de_excelencia: float
@export var preparado: bool = false
@export var intolerancia: Intolerancias

func texto_intolerancia() -> String:
	return Intolerancias.keys()[intolerancia]
