@tool
extends PopochiuHotspot
## Hotspot that changes to another room when clicked.
## Set Target Room in the Inspector to the room's exact name (e.g. "Garden").

@export var target_room := ""


func _on_click() -> void:
	R.goto_room(target_room)
