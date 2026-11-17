class_name Customer
extends Area2D

signal reached_counter
signal served

@export var speed: float = 300.0
@export var direction: Vector2 = Vector2.RIGHT
@export var exit_x: float = 190.0
@export var counter_end_x: float = 775.0

var _is_served: bool = false


func _ready() -> void:
	area_entered.connect(_on_area_entered)


func _process(delta: float) -> void:
	position += direction * speed * delta

	if _is_served and position.x < exit_x:
		queue_free()

	if not _is_served and position.x >= counter_end_x:
		reached_counter.emit()
		queue_free()


func _on_area_entered(area: Area2D) -> void:
	if _is_served:
		return

	if area is Item:
		area.queue_free()
		_is_served = true
		direction = Vector2.LEFT
		served.emit()
