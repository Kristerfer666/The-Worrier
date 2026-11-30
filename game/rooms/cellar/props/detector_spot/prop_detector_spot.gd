@tool
extends PopochiuProp


## The cellar floor, where the earth detector goes.
func _on_item_used(item: PopochiuInventoryItem) -> void:
	if item.script_name == "Detector":
		item.remove()
		Globals.d4.detector_placed = true
		R.Cellar.refresh()
	else:
		await E.command_fallback()
