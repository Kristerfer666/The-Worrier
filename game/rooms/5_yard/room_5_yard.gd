# @popochiu-docs-ignore-class
@tool
extends PopochiuRoom

const Data := preload('room_5_yard_state.gd')

var state: Data = load("res://game/rooms/5_yard/room_5_yard.tres")


#region Virtual ####################################################################################
# Called when Popochiu loads the room. At this point the room is in the scene tree but not yet
# visible.
# Add any code you want to setup the stage before the room is shown to the player (e.g. setting
# character position and facing direction, active walkable area, props visibility, etc.).
func _on_room_entered() -> void:
	$Props/Background.current_frame = 1 if Globals.rainy() else 0  # rain frame
	$Props/Neighbour.visible = Globals.day in [1, 2] or (Globals.day == 4 and Globals.d4.neighbour == 0)
	$Props/LookUp.visible = Globals.day == 2 and Globals.sky_dark
	modulate = Globals.DARK if Globals.day == 2 and Globals.sky_dark else Color.WHITE
	_set_locked(Globals.day == 2 and Globals.d2_talked)



# Called after the room transition completes; the room is now visible.
# Implement this to start cutscenes, play sounds, etc.
# NOTE: this is NOT called when loading a saved game. Use [_on_restore_from_savegame] for that.
func _on_room_transition_finished() -> void:
	# You can use await E.queue([]) to run a sequence of actions here.
	if Globals.day == 2 and not Globals.d2_talked:
		await _day2_cutscene()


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


#region Day 2 ######################################################################################
## The Neighbour stops the player on the way to get wood while the sky slowly darkens.
func _day2_cutscene() -> void:
	Globals.d2_talked = true
	_set_locked(true)
	# The world gets a little darker with every line, reaching full dark on the last one.
	var lines := [
		["Neighbour", "D2_N_1"],
		["Neighbour", "D2_N_2"],
		["Neighbour", "D2_N_3"],
		["Player", "D2_P_1"],
		["Neighbour", "D2_N_4"],
	]
	for i in lines.size():
		var tw := create_tween()
		var target := Color.WHITE.lerp(Globals.DARK, float(i + 1) / lines.size())
		tw.tween_property(self, "modulate", target, Globals.settings.day2_darken_step_time)
		await Globals.say(lines[i][0], lines[i][1])
	Globals.sky_dark = true
	$Props/LookUp.show()

## During the eclipse cutscene the player can't leave or click anything in the yard.
## Only the up arrow works once it appears.
func _set_locked(locked: bool) -> void:
	Globals.cutscene_lock = locked
	$Props/Back.visible = not locked
	$Props/Neighbour.clickable = not locked
	for h in $Hotspots.get_children():
		h.clickable = not locked

#endregion
