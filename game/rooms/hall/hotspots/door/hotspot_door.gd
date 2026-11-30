# @popochiu-docs-ignore-class
@tool
extends PopochiuHotspot
# You can use `E.queue([])` in any of the methods in this script to trigger a sequence of events.
# Use `await E.queue([])` to pause execution until the sequence completes.


#region Virtual ####################################################################################
# When the hotspot is clicked
func _on_click() -> void:
	# Replace the call to E.command_fallback() with your own logic.
	if Globals.day == 4 and Globals.d4.door_planks >= 2:
		return  # sealed, or broken open onto nothing: the yard is gone
	R.goto_room("4Yard")
	# Example: make the player walk to this hotspot, face it, then say something:
#	await C.player.walk_to_clicked()
#	await C.player.face_clicked()
#	await C.player.say("What a nice view")


# Called when the hotspot is double-clicked
func _on_double_click() -> void:
	# Replace the call to E.command_fallback() with your own logic.
	PopochiuUtils.e.command_fallback()
	# Example: on an exit hotspot you could instantly change rooms instead of waiting for the player
	# to walk there.
#	await R.current = R.NewRoom


# When the hotspot is right clicked
func _on_right_click() -> void:
	# Replace the call to E.command_fallback() with your own logic.
	PopochiuUtils.e.command_fallback()
	# Example: make the player face this hotspot and say a line:
#	await C.player.face_clicked()
#	await C.player.say("A window")


# Called when the hotspot is middle clicked
func _on_middle_click() -> void:
	# Replace the call to E.command_fallback() with your own logic.
	PopochiuUtils.e.command_fallback()


# Called when the hotspot is clicked and there is an inventory item selected
func _on_item_used(item: PopochiuInventoryItem) -> void:
	var d: Dictionary = Globals.d4
	if Globals.day == 4 and item.script_name == "Plank" and d.clay_given and d.door_planks < 2:
		# Seal the door only once everything from outside is collected.
		if not (d.fruit_taken and d.egg_taken):
			await Globals.say("Player", "D4_P_NOT_YET")
			return
		item.remove(1)
		d.door_planks += 1
		await Globals.shake(1.0, 0.15)
		R.Hall.refresh()
	elif Globals.day == 4 and item.script_name == "Hammer" and d.mother >= 3 and d.door_hits < Globals.DOOR_HITS:
		await R.Hall.hit_door()
	else:
		await E.command_fallback()


# Called when the hotspot starts moving
func _on_movement_started() -> void:
	pass


# Called when the hotspot stops moving
func _on_movement_ended() -> void:
	pass


#endregion

#region Public #####################################################################################
# Add functions here that are triggered by GUI commands.
#
# If you name the functions following the `on_<command_id>` pattern, they will be automatically
# called when the corresponding command is triggered in the GUI.
#
# For example, if your GUI provides a `look_at` command you could add:
#
#func on_look_at() -> void:
#	pass
#
# This function will be called whenever the `look_at` command is triggered in the GUI while this
# hotspot is the target.
# This keeps the code way more tidy and organized with GUIs with many different commands,
# as opposed to having a single `match` statement in the general-use methods.


#endregion
