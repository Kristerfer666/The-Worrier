@tool
extends PopochiuProp


func _on_click() -> void:
	Globals.d4.fruit_taken = true
	hide()
	I.Fruit.add()
