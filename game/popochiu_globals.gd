extends Node
## Story state shared by every room. Read and change it from any script with `Globals.<name>`.

## All the adjustable numbers live in res://game/settings.tres. Open it to change them in the Inspector.
var settings: GameSettings = load("res://game/settings.tres")

# ---- Testing shortcuts (only in test runs from Godot, never in an exported release) ------------
## The starting day is set in settings.tres (Testing > Debug Start Day).
## While testing, press F1, F2, F3... to jump to the start of that day.
## F4 = start of Day 4. F5 = Day 4, second half (shell cracked, back to 长庐子 for the earth detector).
## F6 = the last day (tea with Mother).


func _ready() -> void:
	_ensure_player.call_deferred()
	_connect_gui.call_deferred()
	_filter = CanvasModulate.new()
	add_child(_filter)
	update_filter()
	_setup_rain()
	_setup_weather_sound()
	_setup_ambience()
	if OS.is_debug_build() and settings.debug_start_day > 1:
		_debug_first_jump.call_deferred()


func _input(event: InputEvent) -> void:
	if not OS.is_debug_build(): return
	if event is InputEventKey and event.pressed and not event.echo:
		var n: int = event.keycode - KEY_F1 + 1
		if n >= 1 and n <= 9:
			get_viewport().set_input_as_handled()
			debug_start_day(n)


func _debug_first_jump() -> void:
	# Wait until the first room is ready, then jump.
	while not (is_instance_valid(R.current) and E.in_room):
		await get_tree().process_frame
	debug_start_day(settings.debug_start_day)


## Jumps to the start of [param n] with everything before it marked as done.
func debug_start_day(n: int) -> void:
	if not E.in_room: return
	# Empty the inventory
	for item_name in PopochiuResources.get_section_keys("inventory_items"):
		var it: PopochiuInventoryItem = I.get_item_instance(item_name)
		if it and it.in_inventory: it.remove()
	_reset_state()
	if n > 1: _complete_day_1()
	if n > 2: _complete_day_2()
	if n > 2: _reset_kitchen()
	if n > 3: _complete_day_3()
	# Days 4 and 5 are one long day in the game. F5 = its second half.
	if n >= 5: _complete_day_4_first_half()
	if n >= 6: d4.bowls_taken = true  # the bowls went into the earth detector
	day = mini(n, 4) if n <= 5 else n - 1
	day_intro_shown = false
	update_filter()
	R.goto_room("OnBed")


func _reset_state() -> void:
	talked_to_neighbour = false
	vase_has_rice = false
	pots = {
		"PotA": {"where": "shed", "contents": [], "dish": ""},
		"PotB": {"where": "shed", "contents": [], "dish": ""},
	}
	chickens_gone = []
	rice_on_table = false
	soup_on_table = false
	mom = Mom.AWAY
	bowls = 0
	soup_served = false
	d2_talked = false
	sky_dark = false
	cutscene_lock = false
	d3_intro_done = false
	d3_ate = false
	axe_taken = false
	tree_state = 0
	logs_on_ground = 0
	planks_made = false
	planks_ground = []
	columns = []
	d4 = D4_START.duplicate(true)
	raining = false
	storm = false
	woke_last_day = false
	doomsday_black = false
	ending_started = false


func _complete_day_1() -> void:
	talked_to_neighbour = true
	pots = {
		"PotA": {"where": "table", "contents": ["rice", "water"], "dish": "rice"},
		"PotB": {"where": "table", "contents": ["chicken", "veggie", "water"], "dish": "soup"},
	}
	chickens_gone = [0]
	rice_on_table = true
	soup_on_table = true
	mom = Mom.LEFT
	bowls = 0
	soup_served = true


func _complete_day_2() -> void:
	d2_talked = true
	sky_dark = true


func _complete_day_3() -> void:
	d3_intro_done = true
	d3_ate = true
	axe_taken = true
	tree_state = 2
	logs_on_ground = 0
	planks_made = true
	columns = COLUMN_ROOMS.duplicate()
	I.Axe.add()
	I.Plank.add(4)


func _complete_day_4_first_half() -> void:
	d4.hammer_taken = true
	d4.wall_broken = true
	d4.crack_hits = 6
	d4.hay_taken = true
	d4.roof_hay = ROOF_HAY
	d4.neighbour = 2
	d4.torch_taken = true
	d4.shell = 5
	raining = true
	I.Hammer.add()
	I.TorchLit.add()


enum Mom { AWAY, KNOCKED, AT_TABLE, ATE_RICE, LEFT }

# ---- Day -------------------------------------------------------------------------------------
var day := 1
var day_intro_shown := false

# ---- Day 1: cooking --------------------------------------------------------------------------
var talked_to_neighbour := false
var vase_has_rice := false
## Each pot: where it is ("shed", "fire", "carried", "table"), what was put in it and the cooked dish.
var pots := {
	"PotA": {"where": "shed", "contents": [], "dish": ""},
	"PotB": {"where": "shed", "contents": [], "dish": ""},
}
var chickens_gone: Array = []
var rice_on_table := false
var soup_on_table := false
var mom := Mom.AWAY
## Both bowls on the dining table: 0 empty, 1 rice, 2 soup.
var bowls := 0
var soup_served := false   ## the soup has gone into the bowls, so the pot on the table is empty

# ---- Day 2: the eclipse ---------------------------------------------------------------------
var d2_talked := false  ## The Neighbour has stopped the player in 5Yard.
var sky_dark := false   ## The world has darkened and the up arrow is showing.
## True during a cutscene the player can't leave: the Back arrow stays hidden.
var cutscene_lock := false

## How dark the yard gets before the eclipse (set in settings.tres).
var DARK: Color:
	get: return settings.day2_yard_dark

# ---- Day 3: columns -------------------------------------------------------------------------
var d3_intro_done := false
var d3_ate := false        ## He has eaten rice, so he can use the axe.
var axe_taken := false
var tree_state := 0        ## 0 standing, 1 fallen, 2 chopped into logs (also the Trees background frame)
var logs_on_ground := 0    ## Logs lying in the Trees room
var planks_made := false
var planks_ground: Array = []  ## planks lying in the Trees room (Plank1..Plank4) after chopping
var columns: Array = []    ## Rooms that have a column: "Bedroom", "Hall", "Storageroom"
const COLUMN_ROOMS := ["Bedroom", "Hall", "Storageroom"]

# ---- Day 4 (and 5): the shell, the earth detector, the storm ------------------------------
## Everything that happens on the long last day. Reset to D4_START by the F-key shortcuts.
const D4_START := {
	"hammer_taken": false, "wall_broken": false, "hay_taken": false, "roof_hay": 0,
	"neighbour": 0,          # 0 in the yard, 1 waiting at the dining table, 2 talked
	"shell": 0,              # 0 none, 1 have it, 2 heated, 3 at Breaking, 4 hammered, 5 cracked, 6 broken
	"torch_taken": false,
	"detector_talk": false,  # 长庐子 asked for melted clay
	"crack_hits": 0,         # hammer hits on the storage room crack (6 opens it)
	"broken": [],            # containers smashed on the shed floor: "storer", "vase", "bowls", "PotA", "PotB"
	"frags": [],             # their pieces: {frame, pos, where: "ground" / "carried" / "fire"}
	"clay_made": false, "clay_taken": false,
	"storer_taken": false, "vase_taken": false, "bowls_taken": false,
	"clay_given": false, "window_planks": 0, "told_balls": false,
	"fruit_taken": false, "egg_taken": false, "balls_given": [],
	"detector_placed": false, "door_planks": 0,
	"mother": 0,             # 0 not come, 1 talked through the door + crash, 2 saw the cellar, 3 cried for help, 4 fell
	"door_hits": 0,
	"detector_taken": false, # picked up from the table once both balls are on it
}
var d4 := D4_START.duplicate(true)
const CLAY_PARTS := ["storer", "vase", "bowls", "PotA", "PotB"]
const ROOF_HAY := 8         ## hay bundles to fix the roof: 2 layers of 4 patches
const DOOR_HITS := 5        ## hammer hits to break the sealed door (one door frame each)
const MOTHER_FALL_HIT := 4   ## the hit on which the storm takes Mother
const FRAGS_PER_BREAK := 1   ## pieces each container breaks into (the shed has 10 piece props, so up to 2)
var raining := false
var storm := false

# ---- Last day: tea with Mother ----------------------------------------------------------------
var woke_last_day := false   ## Mother has woken him and asked him out for tea.
var ending_started := false

# ---- After the eclipse ------------------------------------------------------------------------
## Filters over the whole game (set in settings.tres).
var DAY2_FILTER: Color:
	get: return settings.day2_morning_filter
var AFTER_ECLIPSE_FILTER: Color:
	get: return settings.after_eclipse_filter
var _filter: CanvasModulate


# ---- Helpers ---------------------------------------------------------------------------------
## Hide the room's Back arrow while dialogue or a system message is on screen, so the text
## doesn't sit on top of it.
var _text_open := false


func _connect_gui() -> void:
	G.dialog_line_started.connect(_on_text_started)
	G.system_text_shown.connect(_on_text_started)
	G.dialog_line_finished.connect(_on_text_ended)
	G.system_text_hidden.connect(_on_text_ended)


func _on_text_started(_msg := "") -> void:
	_text_open = true
	_set_back_visible(false)


func _on_text_ended() -> void:
	_text_open = false
	# Wait a moment: if another line follows straight away, keep the arrow hidden.
	await get_tree().create_timer(0.2).timeout
	if not _text_open:
		_set_back_visible(true)


func _set_back_visible(value: bool) -> void:
	if not is_instance_valid(R.current): return
	if value and cutscene_lock: return
	var back := R.current.get_node_or_null("Props/Back")
	if back: back.visible = value


## Popochiu leaves C.player empty when the player character is literally named "Player", which
## breaks the inventory. Create it here if that happened.
func _ensure_player() -> void:
	if not is_instance_valid(C.player):
		C.player = C.get_instance("Player")



## The rain has started (Day 4, after the shell cracks). Rooms with a rain background use frame 1.
func rainy() -> bool:
	return day == 4 and raining


## A slow blink to black and back, the same as changing rooms. [param change] runs while the
## screen is black (for example, hiding a character who has left).
func blink(change: Callable) -> void:
	await PopochiuUtils.t.play_transition(
		PopochiuConfig.get_tl_default_room_transition(),
		PopochiuConfig.get_tl_room_transition_duration(),
		PopochiuConfig.get_tl_room_transition_mode_leave()
	)
	change.call()
	await E.wait(0.3)
	await PopochiuUtils.t.play_transition(
		PopochiuConfig.get_tl_default_room_transition(),
		PopochiuConfig.get_tl_room_transition_duration(),
		PopochiuConfig.get_tl_room_transition_mode_enter()
	)

## Makes a character say a line (a translation key). Works even in rooms without the player in
## them: the speaker is added to the room off-screen so the caption can show.
func say(who: String, line: String) -> void:
	var chr: PopochiuCharacter = C.player if who == "Player" else C.get_character(who)
	if not is_instance_valid(chr): return
	if chr.get_parent() == null:
		R.current.add_character(chr)
	chr.position = Vector2(-200, -200)
	chr.clickable = false
	await chr.say(line)


## Ends the current day: back to bed, and the next day starts.
func go_to_next_day() -> void:
	day += 1
	day_intro_shown = false
	cutscene_lock = false
	if day >= 3: _reset_kitchen()
	update_filter()
	R.goto_room("OnBed")


## Turns the dark filter on once the eclipse has happened (Day 3 and later).
## It darkens the rooms only, not the dialogue or menus.
func update_filter() -> void:
	if _filter:
		if day >= 3:
			_filter.color = AFTER_ECLIPSE_FILTER
		elif day == 2:
			_filter.color = DAY2_FILTER
		else:
			_filter.color = Color.WHITE


## A new day: clean pots in the shed, empty table. (Mother's visit is over.)
func _reset_kitchen() -> void:
	vase_has_rice = false
	pots = {
		"PotA": {"where": "shed", "contents": [], "dish": ""},
		"PotB": {"where": "shed", "contents": [], "dish": ""},
	}
	rice_on_table = false
	soup_on_table = false
	bowls = 0


## Day 3: holding a log, click any empty spot in the Bedroom, Hall or Storageroom to put up a
## column there. OnBed is the Bedroom seen from the bed.
func _unhandled_input(event: InputEvent) -> void:
	if not (event is InputEventMouseButton and event.pressed and event.button_index == MOUSE_BUTTON_LEFT):
		return
	if day != 3 or not I.Log.in_inventory: return
	if not is_instance_valid(I.active) or I.active.script_name != "Log": return
	if not E.in_room or is_instance_valid(E.hovered): return
	var spot: String = "Bedroom" if R.current.script_name == "OnBed" else R.current.script_name
	if not spot in COLUMN_ROOMS or spot in columns: return
	columns.append(spot)
	var col := R.current.get_node_or_null("Props/Column")
	if col: col.show()
	I.Log.remove(1)
	get_viewport().set_input_as_handled()


## A clay container is smashed on the shed floor at [param at]. Its pieces stay there to be picked up.
func break_container(part: String, at: Vector2) -> void:
	d4.broken.append(part)
	var area: Rect2 = settings.fragment_area
	for i in FRAGS_PER_BREAK:
		var off := Vector2(randf_range(-1.0, 1.0), randf_range(-0.5, 0.5)) * settings.fragment_scatter
		var pos: Vector2 = (at + off).clamp(area.position, area.end)
		d4.frags.append({"frame": settings.fragment_frames.pick_random(), "pos": pos, "where": "ground"})
	await shake(1.5, 0.15)


## Every fragment the player carries goes into the fire. Once all five containers are in, the
## clay melts.
func fragments_into_fire() -> void:
	for f: Dictionary in d4.frags:
		if f.where == "carried": f.where = "fire"
	await I.Fragments.remove(I.Fragments.quantity_owned)
	var all_in: bool = d4.frags.all(func(f: Dictionary) -> bool: return f.where == "fire")
	if d4.broken.size() == CLAY_PARTS.size() and all_in and not d4.clay_made:
		d4.clay_made = true
		await E.wait(1.0)
		flash()


## 长庐子 speaks when the story needs him to. Called when entering the Bedroom or OnBed, and when
## he is clicked. Returns true if he said something.
func elder_check() -> bool:
	if day != 4: return false
	if d4.shell == 0 and d4.roof_hay >= ROOF_HAY and d4.neighbour == 2:
		cutscene_lock = true
		for l in [["Elder", "D4_E_S1"], ["Player", "D4_P_S1"], ["Elder", "D4_E_S2"], ["Elder", "D4_E_S3"], ["Elder", "D4_E_S4"]]:
			await say(l[0], l[1])
		I.Oracle.add()
		d4.shell = 1
		cutscene_lock = false
		return true
	if d4.shell >= 5 and not d4.detector_talk:
		for l in [["Player", "D4_P_D1"], ["Player", "D4_P_D2"], ["Elder", "D4_E_D1"], ["Elder", "D4_E_D2"], ["Elder", "D4_E_D3"]]:
			await say(l[0], l[1])
		d4.detector_talk = true
		return true
	if d4.clay_given and d4.window_planks >= 2 and not d4.told_balls:
		await say("Elder", "D4_E_B1")
		d4.told_balls = true
		# He puts the unfinished detector on the bedroom table.
		var det := R.current.get_node_or_null("Props/Detector")
		if det: await blink(det.refresh)
		return true
	return false


func elder_click() -> void:
	if not await elder_check():
		await say("Elder", elder_hint())


## What 长庐子 says when clicked: a nudge towards the next thing to do today.
func elder_hint() -> String:
	if day == 3:
		if not d3_ate: return "D3_E_H_EAT"
		if not axe_taken: return "D3_E_H_AXE"
		if tree_state == 0: return "D3_E_H_TREE"
		if tree_state == 1: return "D3_E_H_FALLEN"
		if logs_on_ground == 4: return "D3_E_H_LOGS"
		if columns.size() < COLUMN_ROOMS.size(): return "D3_E_H_COLUMNS"
		if not planks_made: return "D3_E_H_PLANKS"
		if not planks_ground.is_empty(): return "D3_E_H_PICK"
		return "D3_E_H_REST"
	if day == 4:
		var d := d4
		if not d.wall_broken: return "D4_E_H_WALL"
		if not d.hay_taken: return "D4_E_H_HAY"
		if d.roof_hay < ROOF_HAY: return "D4_E_H_ROOF"
		if d.neighbour == 0: return "D4_E_H_NEIGHBOUR"
		if d.neighbour == 1: return "D4_E_H_TABLE"
		if d.shell == 1: return "D4_E_H_HEAT"
		if d.shell == 2: return "D4_E_H_GROUND"
		if d.shell == 3: return "D4_E_H_STRIKE"
		if d.shell == 4: return "D4_E_H_FLAME"
		if not d.clay_given:
			if d.clay_made: return "D4_E_H_CLAY"
			if d.broken.size() < CLAY_PARTS.size(): return "D4_E_H_BREAK"
			return "D4_E_H_FIRE"
		if d.window_planks < 2: return "D4_E_H_WINDOW"
		if d.balls_given.size() < 2: return "D4_E_H_BALLS"
		if not d.detector_placed: return "D4_E_H_CELLAR"
		if d.door_planks < 2: return "D4_E_H_DOOR"
		if d.mother == 0: return "D4_E_H_WAIT"
		if d.mother == 1: return "D4_E_H_SOUND"
		if d.mother == 2: return "D4_E_H_HELP"
		if d.door_hits < DOOR_HITS: return "D4_E_H_OPEN"
		if d.shell < 6: return "D4_E_H_SHELL"
		return "D4_E_H_ROOF_UP"
	return "D3_E_AGAIN"


func elder_item(item: PopochiuInventoryItem) -> void:
	if item.script_name == "Clay" and d4.detector_talk and not d4.clay_given:
		item.remove()
		d4.clay_given = true
		await say("Elder", "D4_E_C1")
	else:
		await E.command_fallback()


# ---- Rain -------------------------------------------------------------------------------------
## Rain in the outdoor rooms once the shell has cracked. Heavier in the storm.
const OUTDOOR := ["4Yard", "5Yard", "Breaking", "Roof", "Garden", "Coop", "Trees", "CookingShed"]
var _rain: CPUParticles2D
var _rain_storm := false


func _setup_rain() -> void:
	_rain = CPUParticles2D.new()
	var img := Image.create(1, 5, false, Image.FORMAT_RGBA8)
	img.fill(settings.rain_color)
	_rain.texture = ImageTexture.create_from_image(img)
	_rain.amount = settings.rain_amount
	_rain.lifetime = 0.9
	_rain.position = Vector2(160, -10)
	_rain.emission_shape = CPUParticles2D.EMISSION_SHAPE_RECTANGLE
	_rain.emission_rect_extents = Vector2(200, 2)
	_rain.direction = Vector2(-0.15, 1)
	_rain.spread = 2.0
	_rain.gravity = Vector2.ZERO
	_rain.initial_velocity_min = settings.rain_speed - 20.0
	_rain.initial_velocity_max = settings.rain_speed + 20.0
	_rain.z_index = 100
	_rain.emitting = false
	add_child(_rain)


func _process(delta: float) -> void:
	_lightning(delta)
	_weather_sound(delta)
	_chicken_sounds(delta)
	_ambience(delta)
	if not _rain: return
	var show_rain: bool = day == 4 and raining and not doomsday_black and is_instance_valid(R.current) and R.current.script_name in OUTDOOR
	_rain.visible = show_rain
	_rain.emitting = show_rain
	if storm != _rain_storm:
		_rain_storm = storm
		_rain.amount = settings.storm_rain_amount if storm else settings.rain_amount


# ---- Weather sounds ----------------------------------------------------------------------------
const RAIN_LOOP := preload("res://Assets/Audio/rain_loop.wav")
const STORM_LOOP := preload("res://Assets/Audio/storm_loop.wav")
const THUNDERS := [preload("res://Assets/Audio/thunder_1.wav"), preload("res://Assets/Audio/thunder_2.wav"), preload("res://Assets/Audio/thunder_3.wav")]
var _rain_sound: AudioStreamPlayer
var _muffle: AudioEffectLowPassFilter

## Thunder plays on its own "Weather" bus, which can be muffled indoors. The rain sounds the same
## in every room.
func _setup_weather_sound() -> void:
	AudioServer.add_bus()
	var bus := AudioServer.bus_count - 1
	AudioServer.set_bus_name(bus, "Weather")
	AudioServer.set_bus_send(bus, "Master")
	_muffle = AudioEffectLowPassFilter.new()
	_muffle.cutoff_hz = 20000.0
	AudioServer.add_bus_effect(bus, _muffle)
	_rain_sound = AudioStreamPlayer.new()
	add_child(_rain_sound)


func _indoors() -> bool:
	return is_instance_valid(R.current) and not R.current.script_name in OUTDOOR


func _weather_sound(delta: float) -> void:
	if not _rain_sound: return
	var indoors := _indoors()
	_muffle.cutoff_hz = move_toward(_muffle.cutoff_hz, settings.indoor_muffle_hz if indoors else 20000.0, delta * 40000.0)
	if not (rainy() and not doomsday_black):
		if _rain_sound.playing: _rain_sound.stop()
		return
	var stream: AudioStream = STORM_LOOP if storm else RAIN_LOOP
	if _rain_sound.stream != stream or not _rain_sound.playing:
		_rain_sound.stream = stream
		_rain_sound.volume_db = -30.0
		_rain_sound.play()
	var target: float = settings.storm_volume_db if storm else settings.rain_volume_db  # same in every room
	_rain_sound.volume_db = move_toward(_rain_sound.volume_db, target, delta * 20.0)


## Plays a roll of thunder (also used for crashes). [param volume_db] is added to the thunder
## loudness; [param pitch] above 1 makes it sharper and shorter.
func thunder(volume_db := 0.0, pitch := 1.0, delay := 0.0) -> void:
	if delay > 0.0: await get_tree().create_timer(delay).timeout
	if doomsday_black: return
	var p := AudioStreamPlayer.new()
	p.stream = THUNDERS.pick_random()
	p.bus = "Weather"
	p.pitch_scale = pitch
	p.volume_db = settings.thunder_volume_db + volume_db + (settings.indoor_volume_db if _indoors() else 0.0)
	p.add_to_group("thunder")
	add_child(p)
	p.finished.connect(p.queue_free)
	p.play()


## Chickens cluck now and then: loud in the coop, quieter in every other outdoor room, never
## indoors or in the rain.
## Chicken sounds by IMadeIt (OpenGameArt), CC-BY 3.0 - see CREDITS.md. Mostly calm clucks, sometimes a squawk.
const CLUCKS := [preload("res://Assets/Audio/chicken_clucks.wav"), preload("res://Assets/Audio/chicken_clucks.wav"), preload("res://Assets/Audio/chicken_clucks.wav"), preload("res://Assets/Audio/chicken_squawk.wav")]
var _cluck_t := 1.0

func _chicken_sounds(delta: float) -> void:
	if not (E.in_room and is_instance_valid(R.current)): return
	var room: String = R.current.script_name
	if not room in OUTDOOR or rainy() or day == 2 or chickens_gone.size() >= 3:
		return
	_cluck_t -= delta
	if _cluck_t > 0.0: return
	_cluck_t = randf_range(settings.chicken_sound_gap.x, settings.chicken_sound_gap.y)
	var p := AudioStreamPlayer.new()
	p.stream = CLUCKS.pick_random()
	p.pitch_scale = randf_range(0.9, 1.15)  # three different chickens
	p.volume_db = settings.chicken_volume_db if room == "Coop" else settings.chicken_far_volume_db
	add_child(p)
	p.finished.connect(p.queue_free)
	p.play()


# ---- Music and ambience ------------------------------------------------------------------------
## Music: "Mysterious String Quintet" by Shane Ivers (silvermansound.com), CC BY 4.0. See CREDITS.md.
const MUSIC := preload("res://Assets/Audio/music_mysterious_string_quintet.mp3")
const CICADAS := preload("res://Assets/Audio/cicadas_loop.wav")
const BIRDS := [preload("res://Assets/Audio/bird_1.wav"), preload("res://Assets/Audio/bird_2.wav"), preload("res://Assets/Audio/bird_3.wav"), preload("res://Assets/Audio/bird_4.wav")]
var _music: AudioStreamPlayer
var _cicadas: AudioStreamPlayer
var _drone: AudioStreamPlayer
var _bird_t := 3.0
var _music_wait := -1.0   ## seconds until the song (re)starts; -1 = not counting yet
const BEDROOM := ["OnBed", "Bedroom"]
const DRONE := preload("res://Assets/Audio/day2_drone_loop.wav")
## Real recordings: the chicken squawk (IMadeIt, CC-BY 3.0) and a crow caw (zeroisnotnull, CC0).
const SCREECHES := [preload("res://Assets/Audio/screech_chicken.wav"), preload("res://Assets/Audio/screech_crow.wav")]
## Three knocks on a wooden door (Joseph Sardin, BigSoundBank, CC0).
const KNOCK := preload("res://Assets/Audio/knock.wav")
var _screech_t := 6.0

func _setup_ambience() -> void:
	_music = AudioStreamPlayer.new()
	_music.stream = MUSIC
	add_child(_music)
	_cicadas = AudioStreamPlayer.new()
	_cicadas.stream = CICADAS
	add_child(_cicadas)
	_drone = AudioStreamPlayer.new()
	_drone.stream = DRONE
	add_child(_drone)


## Fades a looping sound in (playing at [param target_db]) or out (then stops it).
func _fade(p: AudioStreamPlayer, on: bool, target_db: float, delta: float) -> void:
	var speed: float = settings.ambience_fade_speed * delta
	if on:
		if not p.playing:
			p.volume_db = -50.0
			p.play()
		p.volume_db = move_toward(p.volume_db, target_db, speed)
	elif p.playing:
		p.volume_db = move_toward(p.volume_db, -50.0, speed)
		if p.volume_db <= -49.0: p.stop()


func _one_shot(stream: AudioStream, volume_db: float, pitch := 1.0) -> void:
	var p := AudioStreamPlayer.new()
	p.stream = stream
	p.pitch_scale = pitch
	p.volume_db = volume_db
	add_child(p)
	p.finished.connect(p.queue_free)
	p.play()


func _ambience(delta: float) -> void:
	if not _music: return
	var room: String = R.current.script_name if is_instance_valid(R.current) else ""
	var dry := not rainy() and not doomsday_black
	_music_rules(delta, room, dry)
	_day2_sounds(delta, room)
	# Cicadas and birds: every room while it's dry - but not on Day 2.
	var nature := dry and day != 2
	_fade(_cicadas, nature, settings.cicada_volume_db, delta)
	if not (nature and E.in_room): return
	_bird_t -= delta
	if _bird_t > 0.0: return
	_bird_t = randf_range(settings.bird_gap.x, settings.bird_gap.y)
	_one_shot(BIRDS.pick_random(), settings.bird_volume_db + randf_range(-4.0, 0.0), randf_range(0.85, 1.2))


## The song: never on waking. It starts [member GameSettings.music_start_delay] seconds after the
## player leaves the bedroom, fades out gently near its end, and fades out when he goes back to bed.
## No music on Day 2 or in the rain.
func _music_rules(delta: float, room: String, dry: bool) -> void:
	var allowed: bool = dry and day != 2 and E.in_room and room != "" and not room in BEDROOM and room != "Eclipse"
	var fade_speed: float = 50.0 / maxf(0.1, settings.music_fade_time) * delta
	if _music.playing:
		var left: float = MUSIC.get_length() - _music.get_playback_position()
		var target: float = settings.music_volume_db if allowed and left > settings.music_fade_time else -50.0
		_music.volume_db = move_toward(_music.volume_db, target, fade_speed)
		if target <= -50.0 and _music.volume_db <= -49.0:
			_music.stop()
			_music_wait = settings.music_repeat_gap if allowed else -1.0
		return
	if room in BEDROOM or not allowed:
		_music_wait = -1.0  # leaving the bedroom starts the count again
		return
	if _music_wait < 0.0:
		if _music_wait == -1.0: _music_wait = settings.music_start_delay
		else: return  # played once today and repeating is off
	_music_wait -= delta
	if _music_wait <= 0.0:
		_music_wait = -2.0 if settings.music_repeat_gap < 0.0 else -1.0
		_music.volume_db = -50.0
		_music.play()


## Three knocks at the front door.
func knock() -> void:
	_one_shot(KNOCK, settings.knock_volume_db)


## Day 2: no music or nature sounds. The low drone is there quietly from the morning and rises with
## the darkness during the Neighbour's talk, loudest at the eclipse, fading as he faints. Animals
## screech now and then. The drone comes back for the end of the storm.
func _day2_sounds(delta: float, room: String) -> void:
	var dread := 0.0
	if day == 2 and is_instance_valid(R.current):
		if room == "Eclipse":
			dread = R.current.modulate.v  # fades out as the screen goes black
		elif sky_dark:
			dread = 1.0
		elif room == "5Yard" and d2_talked:
			dread = clampf((1.0 - R.current.modulate.v) / maxf(0.01, 1.0 - DARK.v), 0.0, 1.0)
		dread = maxf(dread, settings.day2_drone_morning) if room != "Eclipse" else dread
	elif day == 4 and d4.mother >= 1 and not doomsday_black:
		# The end of the storm: from the crash in the cellar, through the door, to the sky falling.
		var k: float = 1.0 if d4.shell >= 6 else float(d4.door_hits) / DOOR_HITS * 0.7
		dread = lerpf(settings.ending_drone_start, 1.0, k)
	if dread > 0.01:
		if not _drone.playing: _drone.play()
		_drone.volume_db = settings.day2_drone_volume_db + linear_to_db(dread)
	elif _drone.playing:
		_drone.stop()
	if day != 2 or not E.in_room or room == "Eclipse": return
	_screech_t -= delta
	if _screech_t > 0.0: return
	var lo: float = lerpf(settings.day2_screech_gap_start.x, settings.day2_screech_gap_dark.x, dread)
	var hi: float = lerpf(settings.day2_screech_gap_start.y, settings.day2_screech_gap_dark.y, dread)
	_screech_t = randf_range(lo, hi)
	var far: float = 0.0 if room in OUTDOOR else -6.0
	_one_shot(SCREECHES.pick_random(), settings.day2_screech_volume_db + far + randf_range(-3.0, 0.0), randf_range(0.85, 1.15))


## Silence: no rain, no thunder (the screen has gone black at the end).
func stop_weather_sounds() -> void:
	if _rain_sound: _rain_sound.stop()
	for p in get_tree().get_nodes_in_group("thunder"):
		p.queue_free()


# ---- Lightning ---------------------------------------------------------------------------------
var doomsday_black := false  ## the last asteroid has hit: no more rain or lightning
var _lightning_t := 0.0

## How close the long day is to its end, from 0 (the rain has just started) to 1 (the sky falls).
func storm_progress() -> float:
	var steps := [d4.detector_talk, d4.clay_given, d4.window_planks >= 2, d4.told_balls,
		d4.detector_placed, d4.door_planks >= 2, d4.mother >= 1, d4.door_hits >= DOOR_HITS, d4.shell >= 6]
	return steps.count(true) / float(steps.size())


## Short lightning flashes once it rains, more and more often towards the end.
func _lightning(delta: float) -> void:
	if not (rainy() and not doomsday_black and E.in_room and is_instance_valid(R.current)): return
	var p := storm_progress()
	var lo: float = lerpf(settings.lightning_gap_start.x, settings.lightning_gap_end.x, p)
	var hi: float = lerpf(settings.lightning_gap_start.y, settings.lightning_gap_end.y, p)
	_lightning_t = minf(_lightning_t - delta, hi)  # the story moved on: don't keep waiting long
	if _lightning_t > 0.0: return
	_lightning_t = randf_range(lo, hi)
	var k: float = settings.lightning_strength_outdoors if R.current.script_name in OUTDOOR else settings.lightning_strength_indoors
	var room := R.current
	var tw := create_tween()
	tw.tween_property(room, "modulate", Color(k, k, k), 0.03)
	tw.tween_property(room, "modulate", Color.WHITE, 0.07)
	if randf() < 0.6:  # often a second flicker
		tw.tween_interval(randf_range(0.04, 0.1))
		tw.tween_property(room, "modulate", Color(k, k, k) * 0.8, 0.03)
		tw.tween_property(room, "modulate", Color.WHITE, 0.25)
	# Thunder follows: far away and late at first, close and loud near the end.
	thunder(lerpf(-5.0, 0.0, p), randf_range(0.9, 1.1), lerpf(1.2, 0.1, p) + randf() * 0.3)


## Shakes the current room for a moment (crashes, the storm).
func shake(strength := 3.0, time := 0.6) -> void:
	if not is_instance_valid(R.current): return
	var room := R.current
	var tw := create_tween()
	var steps := int(time / 0.05)
	for i in steps:
		tw.tween_property(room, "position", Vector2(randf_range(-strength, strength), randf_range(-strength, strength)), 0.05)
	tw.tween_property(room, "position", Vector2.ZERO, 0.05)
	await tw.finished


## A white flash over the room, for lightning and crashes.
func flash() -> void:
	if not is_instance_valid(R.current): return
	var room := R.current
	var tw := create_tween()
	tw.tween_property(room, "modulate", Color(3, 3, 3), 0.05)
	tw.tween_property(room, "modulate", Color.WHITE, 0.4)
	await tw.finished


func pot_on_fire() -> String:
	for p in pots:
		if pots[p].where == "fire": return p
	return ""


func pot_with_dish(dish: String) -> String:
	for p in pots:
		if pots[p].dish == dish: return p
	return ""


func day1_food_done() -> bool:
	return rice_on_table and soup_on_table


## True once an ingredient has gone into any pot.
func used(ingredient: String) -> bool:
	for p in pots:
		if ingredient in pots[p].contents: return true
	return false
