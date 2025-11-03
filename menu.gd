extends ColorRect

func toggle_ui():
	visible = not visible
	get_tree().paused = visible

func _on_button_button_up() -> void:
	toggle_ui()
