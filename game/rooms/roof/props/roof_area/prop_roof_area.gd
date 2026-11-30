@tool
extends PopochiuProp


## The roof. Use hay on it 12 times: 3 layers of 4 patches.
func _on_item_used(item: PopochiuInventoryItem) -> void:
	if item.script_name == "Hay" and Globals.d4.roof_hay < 12:
		item.remove(1)
		Globals.d4.roof_hay += 1
		R.Roof.refresh()
	else:
		await E.command_fallback()
