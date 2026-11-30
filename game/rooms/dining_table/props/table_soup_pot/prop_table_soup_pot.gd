@tool
extends PopochiuProp


func _on_click() -> void:
	await R.DiningTable.serve("soup")


func _on_right_click() -> void:
	pass
