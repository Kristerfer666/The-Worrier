@tool
extends PopochiuProp
## A cooking pot in the cooking shed. Its state lives in Globals.pots[pot_id].

# Floor and fire positions are set in res://game/settings.tres (Cooking).
const INGREDIENTS := {"RiceVase": "rice", "Water": "water", "Chicken": "chicken", "Veggie": "veggie"}


var pot_id: String:
	get: return script_name


func refresh() -> void:
	var p: Dictionary = Globals.pots[pot_id]
	visible = p.where in ["shed", "fire"]
	var s: GameSettings = Globals.settings
	position = s.pot_fire_position if p.where == "fire" else (s.pot_a_home if pot_id == "PotA" else s.pot_b_home)
	current_frame = {"": 0, "rice": 1, "soup": 2}[p.dish]


func _on_click() -> void:
	var p: Dictionary = Globals.pots[pot_id]
	# Day 4: the pots are clay too. Take them, to smash them on the shed floor.
	if Globals.day == 4 and Globals.d4.detector_talk:
		p.where = "taken"
		refresh()
		I.Pot.add()
		return
	if p.where == "shed":
		if Globals.pot_on_fire() != "":
			pass
			return
		p.where = "fire"
		refresh()
		pass
		await _try_cook()
		return

	# The pot is on the fire
	if p.dish == "rice":
		p.where = "carried"
		refresh()
		I.RicePot.add()
		pass
	elif p.dish == "soup":
		p.where = "carried"
		refresh()
		I.SoupPot.add()
		pass
	elif p.contents.is_empty():
		p.where = "shed"
		refresh()
		pass
	else:
		pass


func _on_right_click() -> void:
	pass


func _on_item_used(item: PopochiuInventoryItem) -> void:
	var p: Dictionary = Globals.pots[pot_id]
	var ing: String = INGREDIENTS.get(item.script_name, "")
	if ing.is_empty():
		if item.script_name == "Rice":
			pass
		else:
			await E.command_fallback()
		return
	if p.dish != "":
		pass
		return
	if ing in p.contents:
		pass
		return
	var rice: bool = "rice" in p.contents or ing == "rice"
	var soup: bool = "chicken" in p.contents or "veggie" in p.contents or ing in ["chicken", "veggie"]
	if rice and soup:
		pass
		return

	item.remove()
	p.contents.append(ing)
	if ing == "rice":
		# The vase goes back to its place, empty.
		var vase := R.get_prop("RiceVase")
		if vase:
			vase.refresh()
			vase.show()
	pass
	await _try_cook()


func _try_cook() -> void:
	var p: Dictionary = Globals.pots[pot_id]
	if p.where != "fire" or p.dish != "": return
	var c: Array = p.contents
	if "rice" in c and "water" in c:
		p.dish = "rice"
	elif "chicken" in c and "veggie" in c and "water" in c:
		p.dish = "soup"
	else:
		return
	await E.wait(Globals.settings.cook_time)
	refresh()
	pass
