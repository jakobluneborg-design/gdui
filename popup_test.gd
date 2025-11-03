extends ColorRect

@onready var building = load("res://gd_building.tscn")
@onready var destroy_tool = load("res://destroy_tool.tscn")

func toggle_ui():
	visible = not visible

func _on_place_button_up() -> void:
	toggle_ui()
	var new_building = building.instantiate()
	get_tree().current_scene.add_child(new_building)

func _on_destroy_button_up() -> void:
	toggle_ui()
	var new_destroy_tool = destroy_tool.instantiate()
	get_tree().current_scene.add_child(new_destroy_tool)
