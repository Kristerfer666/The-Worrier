@tool
extends PopochiuProp
## One of the 4 hay patches on the roof. Gets thicker with each layer (3 layers x 4 patches = 12 hay).


func refresh() -> void:
	var k := int(script_name.right(1)) - 1
	var n: int = Globals.d4.roof_hay
	var layers := n / 4 + (1 if k < n % 4 else 0)
	visible = layers > 0
	scale = Vector2.ONE * (0.4 + 0.1 * layers)
