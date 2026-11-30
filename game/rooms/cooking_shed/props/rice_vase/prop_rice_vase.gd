@tool
extends PopochiuProp
## The rice vase. Frame 0 has rice in it, frame 1 is empty.

const FULL_ICON := preload("res://Assets/Props/Rice_vase.png")
const EMPTY_ICON := preload("res://Assets/Props/Rice_vase_empty.png")


func refresh() -> void:
	current_frame = 0 if Globals.vase_has_rice else 1


func _on_click() -> void:
	if Globals.day == 4 and Globals.d4.detector_talk and not Globals.d4.vase_taken:
		Globals.d4.vase_taken = true
		hide()
		I.RiceVase.texture = EMPTY_ICON
		I.RiceVase.add()
		return
	if Globals.vase_has_rice:
		Globals.vase_has_rice = false
		hide()
		refresh()
		I.RiceVase.texture = FULL_ICON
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
		refresh()
		pass
	else:
		await E.command_fallback()
