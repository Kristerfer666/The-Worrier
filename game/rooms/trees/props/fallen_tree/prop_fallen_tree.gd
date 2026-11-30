@tool
extends PopochiuProp
## The fallen tree. Chop it with the axe into 4 long logs.


func _on_click() -> void:
	pass


func _on_right_click() -> void:
	pass


func _on_item_used(item: PopochiuInventoryItem) -> void:
	if item.script_name != "Axe" or Globals.day != 3:
		await E.command_fallback()
		return
	Globals.tree_state = 2
	Globals.logs_on_ground = 4
	R.Trees.refresh()
