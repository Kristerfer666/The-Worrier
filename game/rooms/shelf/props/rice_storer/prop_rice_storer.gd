@tool
extends PopochiuProp


func _on_click() -> void:
	if Globals.day == 4 and Globals.d4.detector_talk and not Globals.d4.storer_taken:
		Globals.d4.storer_taken = true
		hide()
		I.RiceStorer.add()
		return
	if I.Rice.in_inventory or I.RiceVase.in_inventory or Globals.vase_has_rice:
		pass
	elif Globals.used("rice") or Globals.rice_on_table:
		pass
	else:
		I.Rice.add()
		pass


func _on_right_click() -> void:
	pass
