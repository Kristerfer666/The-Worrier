@tool
extends PopochiuProp

## The room this arrow goes to. Set it in the Inspector.
@export var target_room := ""


func _on_click() -> void:
	R.goto_room(target_room)
