extends Node2D

@onready var menu = $CanvasLayer
@onready var cozinha: Button = $Button2
@export var target: Node2D

func _ready() -> void:
	cozinha.button_down.connect(ir_cozinha)
	menu.hide()

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass

func _on_button_pressed() -> void:
	menu.visible = !menu.visible

func ir_cozinha():
	menu.visible = false
	target.visible = true
