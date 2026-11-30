@tool
extends PopochiuProp
## Arrow at the top of 5Yard that appears when the sky darkens on Day 2.


func _on_click() -> void:
	R.goto_room("Eclipse")
