@tool
extends PopochiuProp


func _on_click() -> void:
	if I.Water.in_inventory:
		pass
	else:
		I.Water.add()
		pass


func _on_right_click() -> void:
	pass
