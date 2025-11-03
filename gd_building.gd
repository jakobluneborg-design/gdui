extends StaticBody2D

@onready var hitbox = $CollisionShape2D
@onready var area = $Area2D

var placed = false

func _input(event: InputEvent) -> void:
	if not placed and area.colliding == 0 and event.is_action_pressed("lmb"):
		hitbox.disabled = false
		area.set_script(null)
		placed = true
	elif not placed and event.is_action_pressed("ui"):
		queue_free()
		
func _physics_process(_delta: float) -> void:
	if not placed:
		position = get_global_mouse_position()
