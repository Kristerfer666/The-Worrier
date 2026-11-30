@tool
extends PopochiuProp


## The roof. Use hay on it 8 times: 2 layers of 4 patches.
func _on_item_used(item: PopochiuInventoryItem) -> void:
	if item.script_name == "Hay" and Globals.d4.roof_hay < Globals.ROOF_HAY:
		item.remove(1)
		Globals.d4.roof_hay += 1
		R.Roof.refresh()
	else:
		await E.command_fallback()
