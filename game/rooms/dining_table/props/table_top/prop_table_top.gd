@tool
extends PopochiuProp


func _on_click() -> void:
	pass


func _on_right_click() -> void:
	pass


func _on_item_used(item: PopochiuInventoryItem) -> void:
	await R.DiningTable.place_food(item)
