extends CharacterBody2D

@export var lane_positions: Array[float] = [270, 415, 555]

var _current_lane: int = 0


func _ready() -> void:
	_snap_to_lane()


func _input(event: InputEvent) -> void:
	if event.is_action_pressed("move_up"):
		if _current_lane > 0:
			_current_lane -= 1
			_snap_to_lane()
	elif event.is_action_pressed("move_down"):
		if _current_lane < lane_positions.size() - 1:
			_current_lane += 1
			_snap_to_lane()


func _snap_to_lane() -> void:
	position.y = lane_positions[_current_lane]
