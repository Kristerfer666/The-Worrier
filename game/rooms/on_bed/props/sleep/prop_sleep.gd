@tool
extends PopochiuProp


func _on_click() -> void:
	await R.OnBed.try_sleep()


func _on_right_click() -> void:
	pass
