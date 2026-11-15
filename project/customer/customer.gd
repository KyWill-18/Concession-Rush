extends Area2D

@export var speed: float = 50.0
@export var direction: Vector2 = Vector2.RIGHT



func _ready() -> void:
	pass

func _process(delta: float) -> void:
	position += direction * speed * delta
