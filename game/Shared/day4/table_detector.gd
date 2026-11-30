@tool
extends PopochiuProp
## The earth detector on the bedroom table, after 长庐子 has made it (seen in TableBedroom, Bedroom
## and OnBed). Put the fruit and the egg in the dragons' mouths, then take it to the cellar.
## Frames: 0 no balls, 1 fruit, 2 egg, 3 both.


func refresh() -> void:
	var d: Dictionary = Globals.d4
	visible = Globals.day == 4 and d.told_balls and not d.detector_taken
	var b: Array = d.balls_given
	current_frame = (1 if "Fruit" in b else 0) + (2 if "Egg" in b else 0)


func _on_click() -> void:
	var d: Dictionary = Globals.d4
	if d.balls_given.size() == 2:
		d.detector_taken = true
		hide()
		I.Detector.add()


func _on_item_used(item: PopochiuInventoryItem) -> void:
	var d: Dictionary = Globals.d4
	if item.script_name in ["Fruit", "Egg"] and d.told_balls and not item.script_name in d.balls_given:
		item.remove()
		d.balls_given.append(item.script_name)
		refresh()
		if d.balls_given.size() == 2:
			await Globals.say("Elder", "D4_E_DONE")
	else:
		await E.command_fallback()


func _on_right_click() -> void:
	pass
