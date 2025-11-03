extends Area2D

var in_body = []

func destroy_selected():
	for selected in in_body:
		selected.queue_free()

func _input(event: InputEvent) -> void:
	if event.is_action_pressed("lmb"):
		destroy_selected()
	elif event.is_action_pressed("rmb") or event.is_action_pressed("ui"):
		queue_free()

func _on_area_entered(area: Area2D) -> void:
	var parent = area.get_parent()
	if parent.is_in_group("destructible"):
		in_body.append(parent)

func _on_area_exited(area: Area2D) -> void:
	var parent = area.get_parent()
	if parent.is_in_group("destructible"):
		in_body.erase(parent)

func _physics_process(_delta: float) -> void:
	position = get_global_mouse_position()
