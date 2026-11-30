# @popochiu-docs-ignore-class
@tool
extends PopochiuRoom

const Data := preload('room_roof_state.gd')

var state: Data = load("res://game/rooms/roof/room_roof.tres")


#region Virtual ####################################################################################
# Called when Popochiu loads the room. At this point the room is in the scene tree but not yet
# visible.
# Add any code you want to setup the stage before the room is shown to the player (e.g. setting
# character position and facing direction, active walkable area, props visibility, etc.).
func _on_room_entered() -> void:
	refresh()
	pass


# Called after the room transition completes; the room is now visible.
# Implement this to start cutscenes, play sounds, etc.
# NOTE: this is NOT called when loading a saved game. Use [_on_restore_from_savegame] for that.
func _on_room_transition_finished() -> void:
	# You can use await E.queue([]) to run a sequence of actions here.
	# The very end of the long day: the sky collapses.
	if Globals.day == 4 and Globals.d4.shell == 6:
		await _doomsday()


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


#region The end ####################################################################################
## The sky falls: black asteroids rain down faster and faster, crashing into the land and the roof.
## The last one flies straight at the camera and everything goes black. Then he wakes up.
func _doomsday() -> void:
	var st: GameSettings = Globals.settings
	Globals.cutscene_lock = true
	for o in $Props.get_children() + $Hotspots.get_children():
		o.clickable = false
	$Hotspots/Back.hide()
	await Globals.shake(3.0, 1.0)
	var fx := Node2D.new()
	fx.z_index = 50
	add_child(fx)
	var t := 0.0
	while t < st.doomsday_time:
		var p := t / st.doomsday_time
		_asteroid(fx, p)
		if randf() < p * 0.6: _asteroid(fx, p)  # two at once near the end
		var gap: float = lerpf(st.asteroid_gap.x, st.asteroid_gap.y, p)
		await get_tree().create_timer(gap).timeout
		t += gap
	# The last one, straight at the camera.
	var rock := _rock_sprite(12)
	fx.add_child(rock)
	rock.position = Vector2(230, -20)
	rock.scale = Vector2.ONE * 0.4
	Globals.thunder(4.0, 0.7, st.final_asteroid_time * 0.6)  # a huge roar as it comes
	var tw := create_tween().set_parallel()
	tw.tween_property(rock, "position", Vector2(160, 90), st.final_asteroid_time).set_ease(Tween.EASE_IN).set_trans(Tween.TRANS_QUAD)
	tw.tween_property(rock, "scale", Vector2.ONE * 40.0, st.final_asteroid_time).set_ease(Tween.EASE_IN).set_trans(Tween.TRANS_EXPO)
	tw.tween_property(rock, "rotation", randf_range(-1.0, 1.0), st.final_asteroid_time)
	await tw.finished
	# Black.
	Globals.stop_weather_sounds()
	Globals.doomsday_black = true
	modulate = Color.BLACK
	await get_tree().create_timer(st.final_black_time).timeout
	modulate = Color.WHITE
	Globals.go_to_next_day()


## One asteroid falling from the sky. [param p] (0 to 1) is how far into the shower we are: later
## ones are bigger and more of them hit the roof close by.
func _asteroid(fx: Node2D, p: float) -> void:
	var st: GameSettings = Globals.settings
	var near := randf() < 0.25 + p * 0.4   # lands on the roof in front, otherwise on the land beyond
	var size := randi_range(4, 7) if not near else randi_range(7, 12)
	var rock := _rock_sprite(size)
	fx.add_child(rock)
	var land := Vector2(randf_range(10, 310), randf_range(62, 92) if not near else randf_range(110, 165))
	var from := land + Vector2(randf_range(60, 160), -land.y - 30)  # comes in from the upper right
	rock.position = from
	rock.rotation = randf() * TAU
	# Smoke trail
	var trail := CPUParticles2D.new()
	trail.amount = 16
	trail.lifetime = 0.35
	trail.gravity = Vector2.ZERO
	trail.initial_velocity_min = 0.0
	trail.initial_velocity_max = 4.0
	trail.scale_amount_min = 1.0
	trail.scale_amount_max = 2.5
	trail.color = Color(0.12, 0.1, 0.1, 0.8)
	trail.local_coords = false
	rock.add_child(trail)
	var fall: float = randf_range(st.asteroid_fall_time.x, st.asteroid_fall_time.y) * (1.0 - p * 0.3)
	var tw := create_tween()
	tw.tween_property(rock, "position", land, fall).set_ease(Tween.EASE_IN)
	tw.parallel().tween_property(rock, "rotation", rock.rotation + randf_range(-3.0, 3.0), fall)
	tw.tween_callback(_crash.bind(fx, rock, size, near))


## An asteroid hits the ground: a burst of dirt, a shake, and it's gone.
func _crash(fx: Node2D, rock: Node2D, size: int, near: bool) -> void:
	var at := rock.position
	rock.queue_free()
	var dirt := CPUParticles2D.new()
	dirt.position = at
	dirt.one_shot = true
	dirt.explosiveness = 1.0
	dirt.amount = size * 3
	dirt.lifetime = 0.7
	dirt.direction = Vector2.UP
	dirt.spread = 75.0
	dirt.initial_velocity_min = 20.0
	dirt.initial_velocity_max = 40.0 + size * 6.0
	dirt.gravity = Vector2(0, 220)
	dirt.scale_amount_min = 1.0
	dirt.scale_amount_max = 2.0 + size * 0.2
	dirt.color = Color(0.16, 0.12, 0.1)
	dirt.emitting = true
	fx.add_child(dirt)
	get_tree().create_timer(1.2).timeout.connect(dirt.queue_free)
	Globals.shake(2.5 if near else 1.0, 0.25 if near else 0.12)
	Globals.thunder(-2.0 if near else -12.0, randf_range(1.3, 1.8) if near else randf_range(1.6, 2.2))
	if near: Globals.flash()


## A black, jagged pixel-art rock, [param r] pixels across its radius.
func _rock_sprite(r: int) -> Sprite2D:
	var n := r * 2 + 2
	var img := Image.create(n, n, false, Image.FORMAT_RGBA8)
	var c := Vector2(n, n) / 2.0
	var bumps := []
	for i in 8: bumps.append(randf_range(0.75, 1.05))
	for y in n:
		for x in n:
			var v := Vector2(x + 0.5, y + 0.5) - c
			var a := fposmod(v.angle(), TAU) / TAU * 8.0
			var k: float = lerpf(bumps[int(a) % 8], bumps[(int(a) + 1) % 8], a - int(a))
			if v.length() <= r * k:
				# a little light on the upper-left edge
				var edge := v.length() > r * k - 1.2 and v.x + v.y < -r * 0.3
				img.set_pixel(x, y, Color(0.22, 0.2, 0.2) if edge else Color(0.05, 0.04, 0.05))
	var s := Sprite2D.new()
	s.texture = ImageTexture.create_from_image(img)
	s.texture_filter = CanvasItem.TEXTURE_FILTER_NEAREST
	return s

#endregion


#region Day 4 ######################################################################################
func refresh() -> void:
	$Props/Background.current_frame = 1 if Globals.day == 4 and Globals.d4.shell == 6 else 0  # eclipse
	for i in [1, 2, 3, 4]:
		get_node("Props/HayPatch%d" % i).refresh()

#endregion
