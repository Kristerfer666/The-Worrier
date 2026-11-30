@tool
extends PopochiuProp


## The window in TableBedroom. Two planks seal it (after 长庐子 has the clay).
func _on_item_used(item: PopochiuInventoryItem) -> void:
	if item.script_name == "Plank" and Globals.d4.clay_given and Globals.d4.window_planks < 2:
		item.remove(1)
		Globals.d4.window_planks += 1
		await Globals.shake(1.0, 0.15)
		R.TableBedroom.refresh()
	else:
		await E.command_fallback()
