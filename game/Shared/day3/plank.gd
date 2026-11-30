@tool
extends PopochiuProp
## One of the 4 planks lying in the Trees room after the last log is chopped (Plank1..Plank4).
## Click it to pick it up.

var idx: int:
	get: return int(script_name.trim_prefix("Plank"))


func _on_click() -> void:
	Globals.planks_ground.erase(idx)
	hide()
	I.Plank.add(1)


func _on_right_click() -> void:
	pass
