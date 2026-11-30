@tool
extends PopochiuProp
## A vegetable plant in the garden. Cutting it gives one bunch of vegetables.


func _on_click() -> void:
	if I.Veggie.in_inventory:
		pass
	elif Globals.used("veggie"):
		pass
	else:
		I.Veggie.add()
		pass


func _on_right_click() -> void:
	pass
