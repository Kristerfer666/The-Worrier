# @popochiu-docs-ignore-class
@tool
extends PopochiuRoom

const Data := preload('room_on_bed_state.gd')

var state: Data = load("res://game/rooms/on_bed/room_on_bed.tres")


#region Virtual ####################################################################################
# Called when Popochiu loads the room. At this point the room is in the scene tree but not yet
# visible.
# Add any code you want to setup the stage before the room is shown to the player (e.g. setting
# character position and facing direction, active walkable area, props visibility, etc.).
func _on_room_entered() -> void:
	$Props/Background.current_frame = 1 if Globals.rainy() else 0  # rain frame
	$Props/Detector.refresh()
	$Props/Column.visible = "Bedroom" in Globals.columns
	$Props/Elder.visible = Globals.day in [3, 4]
	$Props/MotherWake.visible = Globals.day == 5 and not Globals.woke_last_day
	pass



# Called after the room transition completes; the room is now visible.
# Implement this to start cutscenes, play sounds, etc.
# NOTE: this is NOT called when loading a saved game. Use [_on_restore_from_savegame] for that.
func _on_room_transition_finished() -> void:
	# You can use await E.queue([]) to run a sequence of actions here.
	await _show_day_intro()
	await Globals.elder_check()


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
func _show_day_intro() -> void:
	if Globals.day_intro_shown: return
	Globals.day_intro_shown = true
	if Globals.day > 1:  # no caption when the game first starts
		await G.show_system_text("NEXT_DAY")
	if Globals.day == 3 and not Globals.d3_intro_done:
		Globals.d3_intro_done = true
		await Globals.say("Elder", "D3_E_1")
		await Globals.say("Elder", "D3_E_2")
		await Globals.say("Elder", "D3_E_3")
		await Globals.say("Elder", "D3_E_4")
		await Globals.say("Elder", "D3_E_5")
		await Globals.say("Player", "D3_P_1")
		await Globals.say("Player", "D3_P_2")
		await Globals.say("Player", "D3_P_3")
	# Day 4: the columns aren't enough. He thinks of the roof.
	if Globals.day == 4 and Globals.d4.roof_hay == 0 and not Globals.d4.hammer_taken:
		await Globals.say("Player", "D4_P_START")
	# The last day: Mother is by the bed.
	if Globals.day == 5 and not Globals.woke_last_day:
		Globals.woke_last_day = true
		await Globals.say("Mother", "D5_M_1")
		await Globals.say("Mother", "D5_M_2")
		await Globals.say("Mother", "D5_M_3")
		# She goes out to the table.
		await Globals.blink($Props/MotherWake.hide)


func try_sleep() -> void:
	# Day 1 ends when Mother has gone home. Day 2 ends with the eclipse, not by sleeping.
	if Globals.day == 1 and Globals.mom == Globals.Mom.LEFT:
		Globals.go_to_next_day()
	# Day 3 ends when the three columns are up and the last log is planks.
	elif Globals.day == 3 and Globals.columns.size() == 3 and Globals.planks_made:
		Globals.go_to_next_day()

#endregion
