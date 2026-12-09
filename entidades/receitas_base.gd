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
	if ingredientes.is_empty():
		return 0.0

	var excelencia_total: float = 0.0

	for ingrediente in ingredientes:
		excelencia_total += ingrediente.nivel_de_excelencia

	return excelencia_total / ingredientes.size()

func get_qualidade_fuzzy() -> Dictionary:

	var excelencia = get_excelencia_prato()

	return {
		"ruim": clampf((5.0 - excelencia) / 5.0, 0.0, 1.0),
		"bom": clampf((excelencia - 5.0) / 5.0, 0.0, 1.0)
	}
