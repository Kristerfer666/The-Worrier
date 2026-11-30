@tool
extends PopochiuProp


## Bare ground at Breaking: the shell must touch nature for the divination.
func _on_item_used(item: PopochiuInventoryItem) -> void:
	if item.script_name == "OracleHot" and Globals.d4.shell == 2:
		item.remove()
		Globals.d4.shell = 3
		R.Breaking.refresh()
	else:
		await E.command_fallback()
