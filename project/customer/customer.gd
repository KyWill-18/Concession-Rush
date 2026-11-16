extends Area2D

@export var speed: float = 50.0
@export var direction: Vector2 = Vector2.RIGHT
@export var end_point_x: float = 190.0

var _is_served: bool = false


func _ready() -> void:
	area_entered.connect(_on_area_entered)


func _process(delta: float) -> void:
	position += direction * speed * delta

	if _is_served and position.x < end_point_x:
		queue_free()


func _on_area_entered(area: Area2D) -> void:
	if _is_served:
		return

	if area is Item:
		area.queue_free()
		_is_served = true
		direction = Vector2.LEFT
