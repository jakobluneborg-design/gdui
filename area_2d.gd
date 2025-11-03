extends Area2D

var colliding = 0

func _on_area_entered(area: Area2D) -> void:
	colliding += 1

func _on_area_exited(area: Area2D) -> void:
	colliding -= 1
