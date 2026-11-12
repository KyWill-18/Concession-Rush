extends CharacterBody2D

signal item_served(_current_lane)

@export var lane_positions: Array[float] = [270, 415, 555]

var _current_lane: int = 0


func _ready() -> void:
	_snap_to_lane()


func _physics_process(_delta: float) -> void:
	if Input.is_action_just_pressed("move_up"):
		if _current_lane > 0:
			_current_lane -= 1
			_snap_to_lane()
	if Input.is_action_just_pressed("move_down"):
		if _current_lane < lane_positions.size() - 1:
			_current_lane += 1
			_snap_to_lane()
	if Input.is_action_just_pressed("serve"):
		item_served.emit(global_position)


func _snap_to_lane() -> void:
	position.y = lane_positions[_current_lane]
