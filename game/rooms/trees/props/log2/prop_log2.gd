@tool
extends PopochiuProp
## One of the 4 chopped logs. Clicking takes 3 of them; the last one is chopped into planks.


func _on_click() -> void:
	if Globals.logs_on_ground == 4:
		Globals.logs_on_ground = 1
		I.Log.add(3)
		R.Trees.refresh()


func _on_right_click() -> void:
	pass


func _on_item_used(item: PopochiuInventoryItem) -> void:
	if item.script_name == "Axe" and Globals.logs_on_ground == 1:
		Globals.logs_on_ground = 0
		Globals.planks_made = true
		Globals.planks_ground = [1, 2, 3, 4]  # they fall on the ground; click each to pick it up
		R.Trees.refresh()
	else:
		await E.command_fallback()
