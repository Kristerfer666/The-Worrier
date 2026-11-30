# @popochiu-docs-ignore-class
@tool
extends PopochiuRoom

const Data := preload('room_trees_state.gd')

var state: Data = load("res://game/rooms/trees/room_trees.tres")


#region Virtual ####################################################################################
# Called when Popochiu loads the room. At this point the room is in the scene tree but not yet
# visible.
# Add any code you want to setup the stage before the room is shown to the player (e.g. setting
# character position and facing direction, active walkable area, props visibility, etc.).
func _on_room_entered() -> void:
	refresh()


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


#region Day 3 ######################################################################################
func refresh() -> void:
	$Props/Background.current_frame = Globals.tree_state
	$Props/Axe.visible = not Globals.axe_taken
	$Props/Fruit.visible = not Globals.d4.fruit_taken
	$Props/StandingTree.visible = Globals.tree_state == 0
	$Props/FallenTree.visible = Globals.tree_state == 1
	$Props/Log1.visible = Globals.logs_on_ground >= 1
	for i in [2, 3, 4]:
		get_node("Props/Log%d" % i).visible = Globals.logs_on_ground >= 4
	for i in [1, 2, 3, 4]:
		get_node("Props/Plank%d" % i).visible = i in Globals.planks_ground

#endregion
