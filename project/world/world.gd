extends Node2D

const _ITEM_SCENE = preload("res://food/item.tscn")


func _ready():
	$Worker.item_served.connect(_on_worker_item_served)


func _on_worker_item_served(spawn_position: Vector2) -> void:
	var new_item = _ITEM_SCENE.instantiate()
	new_item.global_position = spawn_position + Vector2(-100,0)
	add_child(new_item)
