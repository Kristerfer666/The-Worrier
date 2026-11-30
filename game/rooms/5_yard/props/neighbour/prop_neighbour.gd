@tool
extends PopochiuProp


func _on_click() -> void:
	if Globals.day == 4:
		await Globals.say("Neighbour", "D4_N_COME")
		Globals.d4.neighbour = 1
		await Globals.blink(hide)
		return
	if Globals.day == 2:
		if Globals.sky_dark:
			await Globals.say("Neighbour", "D2_N_LOOK")
		return
	if Globals.talked_to_neighbour:
		await Globals.say("Neighbour", "D1_N_AGAIN")
		return
	await Globals.say("Neighbour", "D1_N_1")
	await Globals.say("Neighbour", "D1_N_2")
	await Globals.say("Neighbour", "D1_N_3")
	await Globals.say("Player", "D1_P_1")
	await Globals.say("Player", "D1_P_2")
	Globals.talked_to_neighbour = true


func _on_right_click() -> void:
	pass
