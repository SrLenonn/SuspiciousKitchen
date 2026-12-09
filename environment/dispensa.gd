extends Node2D

@onready var button: Button = $Button
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	visible = false
	button.button_down.connect(fechar_cozinha)


func fechar_cozinha() -> void:
	visible = !visible
