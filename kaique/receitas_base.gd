extends Resource
class_name Receitas

@export var nome: String
@export var sprite: Texture2D
@export var ingredientes: Array[IgredientesStatus]

func verificar_intolerancia(intolerancia: IgredientesStatus.Intolerancias) -> bool:
	for ingrediente in ingredientes:
		if intolerancia == ingrediente.intolerancias_ingred:
			return true
	
	return false
	

func get_excelencia_prato() -> float:
	var excelencia_max : float= 0.0
	var contagem: int = 0
	
	for ingrediente in ingredientes:
		excelencia_max += ingrediente.nivel_de_excelencia
		contagem += 1
	
	return excelencia_max/contagem
