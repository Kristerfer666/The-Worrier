@tool
extends PopochiuProp
## A piece of a smashed clay container on the shed floor (Frag1 to Frag10).
## Where it lies and which drawing it shows are kept in Globals.d4.frags.

var idx: int:
	get: return int(script_name.trim_prefix("Frag")) - 1


func refresh() -> void:
	var frags: Array = Globals.d4.frags
	visible = idx < frags.size() and frags[idx].where == "ground"
	if visible:
		position = frags[idx].pos
		current_frame = frags[idx].frame


func _on_click() -> void:
	Globals.d4.frags[idx].where = "carried"
	refresh()
	I.Fragments.add()


func _on_right_click() -> void:
	pass
