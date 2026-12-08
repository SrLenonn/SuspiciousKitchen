extends Control

@export_category("Dados da item")
@export var item_data: IgredientesStatus = IgredientesStatus.new()
var can_drag:bool = true

func _ready() -> void:
	if item_data != null:
		load_data()

func _get_drag_data(at_position: Vector2) -> Variant:
	if item_data == null:
		return ""
	
	var data = {
		"item": item_data,
		"node": self
	}
	
	var preview := self.duplicate()
	preview.get_node("BG").queue_free()
	
	set_drag_preview(preview)
	return data

#TODO
func _can_drop_data(at_position: Vector2, data: Variant) -> bool:
	return can_drag

func _drop_data(at_position: Vector2, data: Variant) -> void:
	if item_data.nome != "":
		data.node.item_data = item_data
		item_data = data.item
		data.node.load_data()
	
	else:
		item_data = data.item
		data.node.clear_slot()
	
	load_data()

func load_data():
	get_node("Icone").texture = item_data.sprite

func clear_slot():
	item_data = IgredientesStatus.new()
	load_data()
