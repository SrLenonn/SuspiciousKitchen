extends Node2D

@onready var menu = $CanvasLayer

func _ready() -> void:
	menu.hide()

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass


func _on_button_pressed() -> void:
	menu.visible = !menu.visible
