extends Control

var contador:float = 0.0
@onready var slot = $"BG/Slot Inventario"
@onready var slider: VSlider = $BG/VSlider

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	#if slot.item_data.nome != "":
	contador += delta
	controlar_slider()

func calcular_exelencia():
	if contador > 2.5:
		pass

func controlar_slider():
	var marcacao: float = contador * 100/5
	
	slider.value = marcacao
