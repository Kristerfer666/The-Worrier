@tool
extends PopochiuProp


## The turtle shell on the ground. Frames: 0 normal, 1 heated, 2 hammered, 3 cracked, 4 broken.
func _on_item_used(item: PopochiuInventoryItem) -> void:
	var s: int = Globals.d4.shell
	if item.script_name == "Hammer" and s == 3:
		Globals.d4.shell = 4
		await Globals.shake(1.5, 0.2)
	elif item.script_name == "TorchLit" and s == 4:
		Globals.d4.shell = 5
		R.Breaking.refresh()
		await E.wait(1.0)
		Globals.raining = true   # the shell cracks, and it starts to rain
	elif item.script_name == "TorchLit" and s == 5 and Globals.d4.door_hits >= Globals.DOOR_HITS:
		Globals.d4.shell = 6     # the end: the shell breaks
		await Globals.shake(2.0, 0.4)
	else:
		await E.command_fallback()
		return
	R.Breaking.refresh()
