extends Control

var contador:float = 0.0
var exelencia_atual: float = 0.0

@onready var slot = $"BG/Slot Inventario"
@onready var slider: VSlider = $BG/VSlider
@onready var rect:ColorRect = $BG/ColorRect
@onready var button: Button = $BG/Button
@onready var fecharButton = $BG/Button2

var parar = false

func _ready() -> void:
	fecharButton.button_down.connect(func ():
		queue_free())
	button.button_down.connect(enviar)

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	if !parar:
		contador += delta
		controlar_slider()

func calcular_exelencia():
	if contador > 2.5:
		pass

func controlar_slider():
	var marcacao: float = contador * 100/5
	
	slider.value = marcacao
	
	if contador < 1.5:
		rect.color = Color.RED
	elif contador < 2.5:
		rect.color = Color.YELLOW
	elif contador < 3:
		rect.color = Color.GREEN
	else:
		rect.color = Color.DARK_RED

func enviar():
	parar = true
