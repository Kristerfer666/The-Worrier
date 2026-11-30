@tool
extends PopochiuProp


func _on_click() -> void:
	Globals.d4.torch_taken = true
	hide()
	I.Torch.add()
