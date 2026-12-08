extends Control

func _on_começar_pressed() -> void:
	get_tree().change_scene_to_file("res://Telas/tutórial.tscn")


func _on_sair_pressed() -> void:
	get_tree().quit()
