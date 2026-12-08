extends CanvasLayer

@onready var page1 = $Panel/page1
@onready var page2 = $Panel/page2

func _ready():
	show_page1()

func show_page1():
	page1.show()
	page2.hide()

func show_page2():
	page1.hide()
	page2.show()
