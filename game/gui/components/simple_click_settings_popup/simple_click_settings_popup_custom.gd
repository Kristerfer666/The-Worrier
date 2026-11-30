@tool
extends "simple_click_settings_popup.gd"

@onready var language: Button = %Language


func _ready() -> void:
	super()
	if Engine.is_editor_hint(): return

	language.pressed.connect(_on_language_pressed)


func _on_language_pressed() -> void:
	if E.current_locale.begins_with("zh"):
		E.current_locale = "en"
	else:
		E.current_locale = "zh"
