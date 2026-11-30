@tool
extends PopochiuProp
## The melted clay, left by the fire once every piece has gone in.


func _on_click() -> void:
	Globals.d4.clay_taken = true
	hide()
	I.Clay.add()


func _on_right_click() -> void:
	pass
