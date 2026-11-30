@tool
extends PopochiuProp


func _on_click() -> void:
	if Globals.day == 4 and Globals.d4.detector_talk and not Globals.d4.vase_taken:
		Globals.d4.vase_taken = true
		hide()
		I.RiceVase.add()
		return
	if Globals.vase_has_rice:
		Globals.vase_has_rice = false
		hide()
		I.RiceVase.add()
		pass
	else:
		pass


func _on_right_click() -> void:
	pass


func _on_item_used(item: PopochiuInventoryItem) -> void:
	if item.script_name == "Rice":
		item.remove()
		Globals.vase_has_rice = true
		pass
	else:
		await E.command_fallback()
