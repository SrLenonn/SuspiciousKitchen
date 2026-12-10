extends Node2D
class_name Estacao

@onready var button: TextureButton = $TextureButton

func _ready() -> void:
	button.button_down.connect(usar_estacao)
	
func usar_estacao():
	print("não implementado")
