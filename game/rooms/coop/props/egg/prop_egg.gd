@tool
extends PopochiuProp


func _on_click() -> void:
	Globals.d4.egg_taken = true
	hide()
	I.Egg.add()
