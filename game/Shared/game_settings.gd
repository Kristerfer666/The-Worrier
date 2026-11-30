class_name GameSettings
extends Resource
## All the numbers you might want to tweak, in one place.
## Open res://game/settings.tres in the FileSystem dock and change them in the Inspector.

@export_group("Testing")
## Start the game on this day with the earlier days done (only in test runs from Godot).
## 0 = normal start. 1-4 = that day, 5 = second half of Day 4, 6 = the last day.
@export_range(0, 6) var debug_start_day := 0

@export_group("Darkness and filters")
## Tint over the whole game on the morning of Day 2.
@export var day2_morning_filter := Color(0.82, 0.8, 0.86)
## How dark the yard gets on Day 2 when the up arrow appears.
@export var day2_yard_dark := Color(0.45, 0.42, 0.5)
## Seconds each darkening step takes during the Day 2 conversation.
@export var day2_darken_step_time := 2.5
## Tint over the whole game after the eclipse (Day 3 on). Closer to black = darker.
@export var after_eclipse_filter := Color(0.68, 0.64, 0.72)

@export_group("Rain")
@export var rain_amount := 160
@export var storm_rain_amount := 400
@export var rain_color := Color(0.75, 0.8, 0.9, 0.55)
@export var rain_speed := 240.0

@export_group("Cooking")
## Where each pot rests on the cooking shed floor.
@export var pot_a_home := Vector2(60, 150)
@export var pot_b_home := Vector2(100, 158)
## Where a pot sits when it's on the fire.
@export var pot_fire_position := Vector2(160, 75)
## Seconds before a full pot turns into rice or soup.
@export var cook_time := 0.8
## Seconds per frame of the fire animation.
@export var fire_frame_time := 0.15

@export_group("Chickens")
## The patch of coop floor the chickens stay inside.
@export var chicken_area := Rect2(60, 115, 200, 45)
## Walking speed in pixels per second.
@export var chicken_speed := 12.0
## Seconds of walking (min, max).
@export var chicken_walk_time := Vector2(0.4, 1.2)
## Seconds standing still (min, max).
@export var chicken_idle_time := Vector2(2.0, 5.0)

@export_group("Clay")
## Which frames of fragments_sheet.png a broken piece can show (picked at random, 0 = first frame).
@export var fragment_frames: Array[int] = [0, 1]
## How far apart the pieces land from where the container was smashed, in pixels.
@export var fragment_scatter := 24.0
## Pieces always land inside this part of the shed floor.
@export var fragment_area := Rect2(40, 115, 240, 50)

## Seconds between chicken sounds (min, max). They're quiet when it rains.
@export var chicken_sound_gap := Vector2(3.0, 7.0)
## Loudness in the coop, and from a distance in the other outdoor rooms.
@export var chicken_volume_db := -4.0
@export var chicken_far_volume_db := -16.0

@export_group("Eclipse")
## Seconds looking at the eclipse before the view shakes.
@export var eclipse_stare_time := 2.5
## How far the view shakes, in pixels.
@export var eclipse_shake := 2.0
## Seconds to fade to black when fainting.
@export var eclipse_fade_time := 2.0

@export_group("Music and ambience")
## Background music loudness (very quiet).
@export var music_volume_db := -20.0
## Seconds after leaving the bedroom on a new day before the song starts.
@export var music_start_delay := 10.0
## Seconds the song takes to fade in, and to fade out (near its end, or on going back to bed).
@export var music_fade_time := 4.0
## Seconds of quiet before the song plays again after it ends. -1 = once per day only.
@export var music_repeat_gap := 60.0
## Cicadas and birds, in every room while it's dry (they go quiet in the rain and the eclipse).
@export var cicada_volume_db := -30.0
@export var bird_volume_db := -24.0
## Seconds between bird chirps (min, max).
@export var bird_gap := Vector2(4.0, 12.0)
## How fast music and ambience fade in and out (decibels per second).
@export var ambience_fade_speed := 12.0

@export_group("Day 2")
## How loud the drone already is when he wakes on Day 2 (0 = silent, 1 = its loudest).
@export_range(0.0, 1.0) var day2_drone_morning := 0.25
## The drone also plays through the end of the storm (from the crash in the cellar to the sky
## falling): how loud it starts (0-1). It rises to its loudest on the roof.
@export_range(0.0, 1.0) var ending_drone_start := 0.3
## The low, uneasy drone at its loudest (when the sky is fully dark and at the eclipse).
@export var day2_drone_volume_db := -8.0
## Seconds between animal screeches on Day 2 at the start and when the sky is dark (min, max).
@export var day2_screech_gap_start := Vector2(10.0, 18.0)
@export var day2_screech_gap_dark := Vector2(2.0, 5.0)
@export var day2_screech_volume_db := -10.0
## Loudness of Mother's knocking.
@export var knock_volume_db := -2.0

@export_group("Weather sounds")
## Loudness of the rain loop, and of the heavier storm loop, in decibels (0 = as made, -6 = half).
@export var rain_volume_db := -6.0
@export var storm_volume_db := -2.0
## Loudness of thunder.
@export var thunder_volume_db := 0.0
## How much quieter thunder is indoors (the rain is the same everywhere).
@export var indoor_volume_db := -3.0
## Muffles thunder indoors: 20000 = not muffled, lower = more muffled (e.g. 2000).
@export var indoor_muffle_hz := 20000.0

@export_group("Lightning")
## Seconds between lightning flashes right after the rain starts (min, max).
@export var lightning_gap_start := Vector2(9.0, 14.0)
## Seconds between flashes at the very end (min, max). It speeds up as the story goes on.
@export var lightning_gap_end := Vector2(1.0, 2.5)
## How bright a flash is outdoors / indoors (1 = no flash).
@export var lightning_strength_outdoors := 2.6
@export var lightning_strength_indoors := 1.6

@export_group("Doomsday on the roof")
## Seconds the asteroids rain down before the last one hits.
@export var doomsday_time := 7.0
## Seconds between asteroids at the start and at the end of the shower.
@export var asteroid_gap := Vector2(0.6, 0.08)
## Seconds an asteroid takes to fall (min, max). Lower is faster.
@export var asteroid_fall_time := Vector2(0.35, 0.6)
## Seconds the last asteroid takes to fly into the camera.
@export var final_asteroid_time := 1.0
## Seconds of black before waking up.
@export var final_black_time := 2.0

@export_group("Ending")
## Seconds for the final fade to black.
@export var ending_fade_time := 4.0
