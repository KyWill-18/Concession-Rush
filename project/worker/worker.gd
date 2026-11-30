extends CharacterBody2D

signal up_pressed
signal down_pressed
signal item_served(spawn_position: Vector2)


func _physics_process(_delta: float) -> void:
	if Input.is_action_just_pressed("move_up"):
		up_pressed.emit()

	if Input.is_action_just_pressed("move_down"):
		down_pressed.emit()

	if Input.is_action_just_pressed("serve"):
		item_served.emit(global_position)
