@tool
extends PopochiuProp
## The rightmost tree. Cut it down with the axe (after eating).


func _on_click() -> void:
	pass


func _on_right_click() -> void:
	pass


func _on_item_used(item: PopochiuInventoryItem) -> void:
	if item.script_name != "Axe" or Globals.day != 3:
		await E.command_fallback()
		return
	if not Globals.d3_ate:
		await Globals.say("Player", "D3_P_HUNGRY")
		return
	Globals.tree_state = 1
	R.Trees.refresh()
