@tool
extends PopochiuProp
## The fire in the stove. Loops through the first 4 frames of the fire sheet.

var _t := 0.0


func _process(delta: float) -> void:
	if Engine.is_editor_hint(): return
	_t += delta
	if _t >= Globals.settings.fire_frame_time:
		_t = 0.0
		current_frame = (current_frame + 1) % 4


func _on_click() -> void:
	pass


func _on_item_used(item: PopochiuInventoryItem) -> void:
	var d: Dictionary = Globals.d4
	match item.script_name:
		"Oracle":
			item.remove()
			I.OracleHot.add()
			d.shell = 2
		"Torch":
			item.remove()
			I.TorchLit.add()
		"Fragments":
			await Globals.fragments_into_fire()
			R.CookingShed.refresh_clay()
		_:
			await E.command_fallback()


func _on_right_click() -> void:
	pass
