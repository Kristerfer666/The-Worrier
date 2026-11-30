@tool
extends PopochiuProp


func _on_click() -> void:
	Globals.d4.hammer_taken = true
	hide()
	I.Hammer.add()
