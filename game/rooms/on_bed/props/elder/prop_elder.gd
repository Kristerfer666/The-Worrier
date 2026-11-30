@tool
extends PopochiuProp
## 长庐子 (Chang Luzi). Sits by the bed on Days 3 and 4, seen from both the Bedroom and OnBed.


func _on_click() -> void:
	await Globals.elder_click()


func _on_right_click() -> void:
	pass


func _on_item_used(item: PopochiuInventoryItem) -> void:
	await Globals.elder_item(item)
