# @popochiu-docs-ignore-class
@tool
extends PopochiuRoom

const Data := preload('room_dining_table_state.gd')

var state: Data = load("res://game/rooms/dining_table/room_dining_table.tres")


#region Virtual ####################################################################################
# Called when Popochiu loads the room. At this point the room is in the scene tree but not yet
# visible.
# Add any code you want to setup the stage before the room is shown to the player (e.g. setting
# character position and facing direction, active walkable area, props visibility, etc.).
func _on_room_entered() -> void:
	$Props/Neighbour.visible = Globals.day == 4 and Globals.d4.neighbour == 1
	$Props/BowlL.visible = not Globals.d4.bowls_taken
	$Props/BowlR.visible = not Globals.d4.bowls_taken
	refresh()



# Called after the room transition completes; the room is now visible.
# Implement this to start cutscenes, play sounds, etc.
# NOTE: this is NOT called when loading a saved game. Use [_on_restore_from_savegame] for that.
func _on_room_transition_finished() -> void:
	# You can use await E.queue([]) to run a sequence of actions here.
	if Globals.day == 5 and not Globals.ending_started:
		await _ending()
		return
	if Globals.day == 4 and Globals.d4.neighbour == 1:
		for l in [["Neighbour", "D4_N_1"], ["Player", "D4_P_N1"], ["Neighbour", "D4_N_2"], ["Neighbour", "D4_N_3"], ["Neighbour", "D4_N_4"], ["Player", "D4_P_N2"]]:
			await Globals.say(l[0], l[1])
		Globals.d4.neighbour = 2
		await Globals.blink($Props/Neighbour.hide)


# Called before Popochiu unloads the room.
# At this point the screen is black, processing is disabled, and characters
# have been removed from the $Characters node.
# Implement cleanup code, handle custom data or states before leaving the room, etc. if needed.
func _on_room_exited() -> void:
	pass


# Called after loading a saved game. The state of the room and all its objects is
# completely restored at this point. Use this to resume ongoing events,
# re-establish connections, or restart ambient audio.
# NOTE: `_on_room_transition_finished()` is NOT called when loading a savegame.
# If you need to run its code when loading a savegame, you can call it explicitly from this method.
func _on_restore_from_savegame() -> void:
	pass


#endregion


#region Day 1 ######################################################################################
func refresh() -> void:
	$Props/TableRicePot.visible = Globals.rice_on_table
	$Props/TableSoupPot.visible = Globals.soup_on_table
	$Props/Mother.visible = Globals.mom in [Globals.Mom.AT_TABLE, Globals.Mom.ATE_RICE] or Globals.day == 5
	$Props/TeaL.visible = Globals.day == 5
	$Props/TeaR.visible = Globals.day == 5
	if not Globals.ending_started:
		$Props/TeaL.current_frame = 0
		$Props/TeaR.current_frame = 0
	# Bowls: 0 empty, 1 rice, 2 soup
	$Props/BowlL.current_frame = Globals.bowls
	$Props/BowlR.current_frame = Globals.bowls
	# A pot shows empty (frame 0) once its food has been served into the bowls.
	var rice_served := Globals.mom in [Globals.Mom.ATE_RICE, Globals.Mom.LEFT]
	var soup_served: bool = Globals.soup_served
	$Props/TableRicePot.current_frame = 0 if rice_served else 1
	$Props/TableSoupPot.current_frame = 0 if soup_served else 2


## A pot of rice or soup was used on the table or a bowl.
func place_food(item: PopochiuInventoryItem) -> void:
	# Day 3: he eats a bowl of rice alone before he can work.
	if Globals.day == 3:
		if item.script_name == "RicePot" and not Globals.d3_ate:
			item.remove()
			$Props/BowlL.current_frame = 1
			await E.wait(1.5)
			$Props/BowlL.current_frame = 0
			Globals.d3_ate = true
		else:
			await E.command_fallback()
		return
	match item.script_name:
		"RicePot":
			Globals.rice_on_table = true
		"SoupPot":
			Globals.soup_on_table = true
		_:
			await E.command_fallback()
			return
	item.remove()
	refresh()
	if Globals.day1_food_done() and Globals.mom == Globals.Mom.AWAY:
		# Mother arrives while the player is at the table; she is in the hall when he leaves.
		Globals.mom = Globals.Mom.KNOCKED
		await E.wait(1.0)
		Globals.knock()  # three knocks at the front door


## The player clicked one of the pots on the table.
## Rice first: both bowls fill, they talk and eat, the bowls are empty again and Mother waits.
## Then soup: the same, and Mother goes home.
func serve(dish: String) -> void:
	if dish == "rice" and Globals.mom == Globals.Mom.AT_TABLE:
		Globals.mom = Globals.Mom.ATE_RICE
		Globals.bowls = 1
		refresh()
		await Globals.say("Mother", "D1_M_RICE_1")
		await Globals.say("Player", "D1_P_RICE_1")
		await Globals.say("Mother", "D1_M_RICE_2")
		await Globals.say("Mother", "D1_M_RICE_3")
		Globals.bowls = 0  # eaten
		refresh()
	elif dish == "soup" and Globals.mom == Globals.Mom.ATE_RICE and Globals.bowls == 0:
		Globals.bowls = 2
		Globals.soup_served = true
		refresh()
		await Globals.say("Mother", "D1_M_SOUP_1")
		await Globals.say("Player", "D1_P_SOUP_1")
		await Globals.say("Player", "D1_P_SOUP_2")
		await Globals.say("Mother", "D1_M_SOUP_2")
		Globals.bowls = 0  # eaten
		refresh()
		await Globals.say("Mother", "D1_M_SOUP_3")
		await E.wait(0.5)
		# Mother goes home.
		await Globals.blink(func():
			Globals.mom = Globals.Mom.LEFT
			refresh())

#endregion


#region Ending #####################################################################################
## The last scene: tea with Mother. A cutscene the player can't leave. They talk, drink their tea,
## and the screen slowly fades to black.
func _ending() -> void:
	Globals.ending_started = true
	Globals.cutscene_lock = true
	$Props/Back.hide()
	for o in $Props.get_children() + $Hotspots.get_children():
		o.clickable = false
	await E.wait(1.0)
	for l in [["Mother", "D5_M_E1"], ["Player", "D5_P_E1"], ["Mother", "D5_M_E2"], ["Mother", "D5_M_E3"], ["Mother", "D5_M_E4"], ["Mother", "D5_M_E5"]]:
		await Globals.say(l[0], l[1])
	# They drink their tea.
	await E.wait(1.5)
	$Props/TeaL.current_frame = 1  # empty cup
	await E.wait(1.0)
	$Props/TeaR.current_frame = 1
	await E.wait(1.0)
	# Slowly fade to black.
	var tw := create_tween()
	tw.tween_property(self, "modulate", Color.BLACK, Globals.settings.ending_fade_time)
	await tw.finished
	await _show_end_screen()


## TODO: the end screen (credits, a last line...). For now the screen just stays black.
func _show_end_screen() -> void:
	pass

#endregion

