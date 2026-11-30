@tool
extends PopochiuProp


func _on_click() -> void:
	Globals.axe_taken = true
	hide()
	I.Axe.add()


func _on_right_click() -> void:
	pass
