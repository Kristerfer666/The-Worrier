# @popochiu-docs-ignore-class
@tool
extends PopochiuRoom

const Data := preload('room_4_yard_state.gd')

var state: Data = load("res://game/rooms/4_yard/room_4_yard.tres")


#region Virtual ####################################################################################
# Called when Popochiu loads the room. At this point the room is in the scene tree but not yet
# visible.
# Add any code you want to setup the stage before the room is shown to the player (e.g. setting
# character position and facing direction, active walkable area, props visibility, etc.).
func _on_room_entered() -> void:
	$Props/Background.current_frame = 1 if Globals.rainy() else 0  # rain frame
	var gone: bool = Globals.day == 4 and Globals.d4.door_hits >= Globals.DOOR_HITS
	$Props/Background.modulate = Color.BLACK if gone else Color.WHITE
	for h in $Hotspots.get_children():
		h.clickable = not gone
	$Props/Neighbour.visible = Globals.day in [1, 2] or (Globals.day == 4 and Globals.d4.neighbour == 0)
	# Seen from a distance only: no hover, no click (you talk to him in 5Yard).
	$Props/Neighbour.clickable = false
	$Props/Neighbour.description = ""
	modulate = Globals.DARK if Globals.day == 2 and Globals.sky_dark else Color.WHITE



# Called after the room transition completes; the room is now visible.
# Implement this to start cutscenes, play sounds, etc.
# NOTE: this is NOT called when loading a saved game. Use [_on_restore_from_savegame] for that.
func _on_room_transition_finished() -> void:
	# You can use await E.queue([]) to run a sequence of actions here.
	pass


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
