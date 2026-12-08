extends Node2D

var preferences: Array[String] = []
var nivel: int 
var type_options: Array[String] = ["vampiro","zombie","lobisomem","humano"]
var type: String = type_options.pick_random()


@onready var character_body: Sprite2D = $body
@onready var character_hair: Sprite2D = $hair
@onready var character_acessories: Sprite2D = $acessories
const SIZE = Vector2(64, 96)
const body_columns: int = 6
const hair_columns: int = 4
const acessories_columns: int = 3

var body_options: Array[int] = [0,6,12,18]
var body_id: int = body_options.pick_random()
var hair_id: int = set_hair(body_id,type)
var acessories_id: int = set_acessorie(type)

var new_body: int = body_id

var bx: int = (new_body % body_columns) * SIZE.x
var by: int = (new_body / body_columns) * SIZE.y
var hx: int = (hair_id % hair_columns) * SIZE.x
var hy: int = (hair_id / hair_columns) * SIZE.y
var ax: int = (acessories_id % acessories_columns) * SIZE.x
var ay: int = (acessories_id / acessories_columns) * SIZE.y

enum State {
	parado,
	alegre,
	zangado
}

var current_state: State = State.alegre

func _cause_stress() -> int:
	return 2*nivel

func generate_character():
	new_body = randi_range(0, body_columns - 1)
	hair_id = randi_range(0, hair_columns - 1)
	acessories_id = randi_range(0, acessories_columns - 1)

	character_body.region_enabled = true

	character_body.region_rect = Rect2(
		bx,
		by,
		SIZE.x,
		SIZE.y
	)
	
	character_hair.region_enabled = true

	character_hair.region_rect = Rect2(
		hx,
		hy,
		SIZE.x,
		SIZE.y
	)
	
	character_acessories.region_enabled = true

	character_acessories.region_rect = Rect2(
		ax,
		ay,
		SIZE.x,
		SIZE.y
	)

func set_hair(value:int, type:String) -> int:
	
	var new_id: int
	
	var hair_gen: int
	var options_fem: Array[int] = [0,1]
	var options_masc: Array[int] = [2,3,4,5,6,7,8,9,10,11,12]
	
	if value == 0 || value == 6:
		hair_gen = options_fem.pick_random()
	else:
		hair_gen = options_masc.pick_random()
	
	var options_humano: Array[int] = [0,2,5]
	var options_vampiro: Array[int] = [3,4,5]
	var options_zombie: Array[int] = [0,6]
	var options_lobisomem: Array[int] = [1,2,3]
	
	if type == "humano":
		hair_gen = hair_gen+16*options_humano.pick_random()
	if type == "vampiro":
		hair_gen = hair_gen+16*options_vampiro.pick_random()
	if type == "zombie":
		hair_gen = hair_gen+16*options_zombie.pick_random()
	if type == "lobisomem":
		hair_gen = hair_gen+16*options_lobisomem.pick_random()
	new_id = hair_gen
	
	return new_id

func set_acessorie(type:String) -> int:
	
	var new_id: int
	
	if type == "humano":
		new_id = 3
	if type == "vampiro":
		new_id = 0
	if type == "zombie":
		new_id = 1
	if type == "lobisomem":
		new_id = 2
	
	return new_id

func new_state() -> void:
	
	match current_state:
		State.parado:
			new_body = body_id 
			generate_character()
		
		State.alegre:
			new_body = body_id + 1
			generate_character()
		
		State.zangado:
			new_body = body_id + 5
			generate_character()

func _ready() -> void:
	print("tipo: ", type)

func _process(delta: float) -> void:
	new_state()
	pass
