extends CharacterBody2D

const speed = 300

@onready var inventory = $PlayerUI/Inventory
@onready var menu = $PlayerUI/Menu

func _input(event: InputEvent) -> void:
	if event.is_action_pressed("ui"):
		inventory.toggle_ui()
	elif event.is_action_pressed("menu"):
		menu.toggle_ui()

func _physics_process(_delta: float) -> void:
	var input_vector = Input.get_vector("left", "right", "up", "down")
	velocity = input_vector * speed
	move_and_slide()
