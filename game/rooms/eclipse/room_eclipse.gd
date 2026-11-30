# @popochiu-docs-ignore-class
@tool
extends PopochiuRoom

const Data := preload('room_eclipse_state.gd')

var state: Data = load("res://game/rooms/eclipse/room_eclipse.tres")


#region Virtual ####################################################################################
# Called when Popochiu loads the room. At this point the room is in the scene tree but not yet
# visible.
# Add any code you want to setup the stage before the room is shown to the player (e.g. setting
# character position and facing direction, active walkable area, props visibility, etc.).
func _on_room_entered() -> void:
	pass


# Called after the room transition completes; the room is now visible.
# Implement this to start cutscenes, play sounds, etc.
# NOTE: this is NOT called when loading a saved game. Use [_on_restore_from_savegame] for that.
func _on_room_transition_finished() -> void:
	# You can use await E.queue([]) to run a sequence of actions here.
	await _faint()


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
## The player stares at the eclipse, the view shakes, then everything goes black.
## TODO: shouting and yelling in the background once there are sound effects.
func _faint() -> void:
	var st: GameSettings = Globals.settings
	await E.wait(st.eclipse_stare_time)
	var tw := create_tween()
	for i in 12:
		tw.tween_property(self, "position", Vector2(randf_range(-st.eclipse_shake, st.eclipse_shake), randf_range(-st.eclipse_shake, st.eclipse_shake)), 0.06)
	tw.tween_property(self, "position", Vector2.ZERO, 0.06)
	tw.tween_property(self, "modulate", Color.BLACK, st.eclipse_fade_time)
	await tw.finished
	await E.wait(1.0)
	Globals.go_to_next_day()

#endregion
