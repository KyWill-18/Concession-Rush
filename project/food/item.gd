extends Area2D

@export var speed: float = 100.0
@export var direction: Vector2 = Vector2.LEFT


func _process(delta: float) -> void:
	position += direction.normalized() * speed * delta
