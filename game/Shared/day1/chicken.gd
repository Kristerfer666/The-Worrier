@tool
extends PopochiuProp
## One of the three chickens in the coop. Only one can be carried, and the soup needs only one.

var chicken_id: int:
	get: return int(script_name.right(1)) - 1

# ---- Wandering ----------------------------------------------------------------------------------
## Speed, timing and the area they walk in are set in res://game/settings.tres (Chickens).

var _walking := false
var _timer := 0.0
var _dir := Vector2.ZERO
var _bob_t := 0.0
var _started := false


func _process(delta: float) -> void:
	if Engine.is_editor_hint() or not visible: return
	if not _started:
		_started = true
		_timer = randf_range(0.0, Globals.settings.chicken_idle_time.y)  # so the three chickens don't move in sync
	_timer -= delta
	if _timer <= 0.0:
		_walking = not _walking
		if _walking:
			_timer = randf_range(Globals.settings.chicken_walk_time.x, Globals.settings.chicken_walk_time.y)
			_dir = Vector2.from_angle(randf() * TAU) * Vector2(1.0, 0.5)
			$Sprite2D.flip_h = _dir.x < 0.0
		else:
			_timer = randf_range(Globals.settings.chicken_idle_time.x, Globals.settings.chicken_idle_time.y)
			$Sprite2D.offset.y = 0
			current_frame = randi() % frames  # a new pose: pecking, looking around
	if _walking:
		var next := position + _dir.normalized() * Globals.settings.chicken_speed * delta
		if not Globals.settings.chicken_area.has_point(next):
			_dir = -_dir  # turn around at the edge
			$Sprite2D.flip_h = _dir.x < 0.0
		else:
			position = next
		# Little hop while walking
		_bob_t += delta
		if _bob_t >= 0.12:
			_bob_t = 0.0
			$Sprite2D.offset.y = -1 if $Sprite2D.offset.y == 0 else 0


func refresh() -> void:
	current_frame = chicken_id
	visible = not chicken_id in Globals.chickens_gone


func _on_click() -> void:
	if I.Chicken.in_inventory:
		pass
	elif Globals.used("chicken"):
		pass
	else:
		Globals.chickens_gone.append(chicken_id)
		refresh()
		I.Chicken.add()
		pass


func _on_right_click() -> void:
	pass
