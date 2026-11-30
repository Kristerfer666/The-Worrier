@tool
extends PopochiuProp
## The shed floor. On Day 4, smash a clay container here to break it into pieces.

const PARTS := {"RiceStorer": "storer", "RiceVase": "vase", "Bowls": "bowls"}


func _on_click() -> void:
	pass


func _on_item_used(item: PopochiuInventoryItem) -> void:
	var d: Dictionary = Globals.d4
	var part: String = PARTS.get(item.script_name, "")
	if item.script_name == "Pot":
		part = "PotB" if "PotA" in d.broken else "PotA"
	if Globals.day == 4 and d.detector_talk and part != "" and not part in d.broken:
		await item.remove(1)
		await Globals.break_container(part, get_global_mouse_position())
		R.CookingShed.refresh_clay()
	else:
		await E.command_fallback()


func _on_right_click() -> void:
	pass
