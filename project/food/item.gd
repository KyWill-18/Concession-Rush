class_name Item
extends Area2D

@export var speed: float = 200.0
@export var direction: Vector2 = Vector2.LEFT
@export var end_point_x: float = 200.0


func _process(delta: float) -> void:
	position += direction.normalized() * speed * delta
	if position.x <= end_point_x:
		queue_free()
