extends Estacao

@onready var mini_game = preload("res://entidades/mini_game_fogao.tscn")

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	super._ready()


func usar_estacao():
	var cena = mini_game.instantiate()
	get_parent().add_child(cena)
