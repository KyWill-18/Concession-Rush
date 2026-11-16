extends Node2D

const _ITEM_SCENE = preload("res://food/item.tscn")
const _CUSTOMER_SCENE = preload("res://customer/customer.tscn")
const _ITEM_SPAWN_OFFSET := Vector2(-100.0, 0.0)

@onready var _customer_spawn_timer: Timer = $CustomerSpawnTimer
@onready var _spawn_points: Node2D = $CustomerSpawnPoints


func _ready() -> void:
	$Worker.item_served.connect(_on_worker_item_served)
	_customer_spawn_timer.timeout.connect(_spawn_customer)


func _on_worker_item_served(spawn_position: Vector2) -> void:
	var new_item: Area2D = _ITEM_SCENE.instantiate()
	new_item.global_position = spawn_position + _ITEM_SPAWN_OFFSET
	add_child(new_item)


func _spawn_customer() -> void:
	var new_customer: Customer = _CUSTOMER_SCENE.instantiate()
	new_customer.reached_counter.connect(_on_customer_reached_counter)
	add_child(new_customer)

	var chosen_spawn: Marker2D = _spawn_points.get_children().pick_random()
	new_customer.global_position = chosen_spawn.global_position


func _on_customer_reached_counter() -> void:
	print("Customer reached the end of the counter!")
