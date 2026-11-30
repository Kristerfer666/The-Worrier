# @popochiu-docs-ignore-class
@tool
extends PopochiuRoom

const Data := preload('room_hall_state.gd')

var state: Data = load("res://game/rooms/hall/room_hall.tres")


#region Virtual ####################################################################################
# Called when Popochiu loads the room. At this point the room is in the scene tree but not yet
# visible.
# Add any code you want to setup the stage before the room is shown to the player (e.g. setting
# character position and facing direction, active walkable area, props visibility, etc.).
func _on_room_entered() -> void:
	refresh()
	$Props/Column.visible = "Hall" in Globals.columns
	# After the food is on the table, Mother is already waiting in the hall.
	$Props/Mother.visible = Globals.mom == Globals.Mom.KNOCKED



# Called after the room transition completes; the room is now visible.
# Implement this to start cutscenes, play sounds, etc.
# NOTE: this is NOT called when loading a saved game. Use [_on_restore_from_savegame] for that.
func _on_room_transition_finished() -> void:
	# You can use await E.queue([]) to run a sequence of actions here.
	if Globals.mom == Globals.Mom.KNOCKED:
		await mother_arrives()
	elif Globals.day == 4:
		await _day4_door_scene()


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
## Mother is in the hall when the player walks in. She greets him, then goes to the table.
func mother_arrives() -> void:
	await Globals.say("Mother", "D1_M_ARRIVE_1")
	await Globals.say("Player", "D1_P_ARRIVE_1")
	await Globals.say("Mother", "D1_M_ARRIVE_2")
	await E.wait(0.5)
	Globals.mom = Globals.Mom.AT_TABLE
	await Globals.blink($Props/Mother.hide)

#endregion


#region Day 4 ######################################################################################
func refresh() -> void:
	var d: Dictionary = Globals.d4
	# The door sits in the doorway, in front of the hall background.
	# Frame 0 normal, 1 one plank, 2 sealed, 3-7 broken by the hammer.
	var hits: int = d.door_hits
	# Once the door is broken, the yard is gone: the door leads nowhere.
	var gone: bool = Globals.day == 4 and hits >= Globals.DOOR_HITS
	$Hotspots/Door.clickable = not gone
	# Once Mother is out in the storm, the eclipse is outside: it shows through the cracks as you
	# break the door.
	$Props/Background.current_frame = 1 if Globals.day == 4 and (d.mother >= 3 or hits > 0) else 0
	if Globals.day != 4:
		$Props/FrontDoor.current_frame = 0
	elif hits > 0:
		$Props/FrontDoor.current_frame = 2 + mini(hits, Globals.DOOR_HITS)  # a new crack every hit
	else:
		$Props/FrontDoor.current_frame = mini(d.door_planks, 2)


func _day4_door_scene() -> void:
	var d: Dictionary = Globals.d4
	# Mother arrives in the rain once the door is sealed and the detector is in the cellar.
	if d.mother == 0 and d.door_planks >= 2 and d.detector_placed:
		await E.wait(1.0)
		Globals.knock()  # Mother knocks on the sealed door
		await E.wait(2.0)
		for l in [["Mother", "D4_M_1"], ["Player", "D4_P_M1"], ["Mother", "D4_M_2"], ["Mother", "D4_M_3"], ["Mother", "D4_M_4"], ["Mother", "D4_M_5"]]:
			await Globals.say(l[0], l[1])
		# Crash, popping, ringing.
		await E.wait(0.5)
		Globals.thunder(3.0, 0.8)
		Globals.flash()
		await Globals.shake(4.0, 1.2)
		d.mother = 1


## Hammering the sealed door open. It takes 6 hits; on the 4th, the storm takes Mother.
func hit_door() -> void:
	var d: Dictionary = Globals.d4
	d.door_hits += 1
	refresh()
	await Globals.shake(2.0, 0.2)
	if d.door_hits == Globals.MOTHER_FALL_HIT:
		Globals.storm = true
		Globals.thunder(3.0, 0.85)
		Globals.flash()
		await Globals.shake(5.0, 1.5)
		await Globals.say("Mother", "D4_M_FALL")
		d.mother = 4

#endregion
