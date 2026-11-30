@tool
extends PopochiuProp


func _on_click() -> void:
	if Globals.day == 4 and Globals.d4.detector_talk and not Globals.d4.bowls_taken:
		Globals.d4.bowls_taken = true
		I.Bowls.add()
		R.DiningTable.refresh()
		$"../BowlL".hide()
		$"../BowlR".hide()
		return
	pass


func _on_right_click() -> void:
	pass


func _on_item_used(item: PopochiuInventoryItem) -> void:
	await R.DiningTable.place_food(item)
