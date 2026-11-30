@tool
extends PopochiuProp


func _on_click() -> void:
	Globals.d4.hay_taken = true
	hide()
	I.Hay.add(Globals.ROOF_HAY)
