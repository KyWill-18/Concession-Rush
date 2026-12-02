class_name Customer
extends Area2D

signal reached_counter
signal served

@export var speed: float = 80.0
@export var direction: Vector2 = Vector2.RIGHT
@export var exit_x: float = 190.0

var _start_x: float = 0.0
var _counter_end_x: float = 800.0
var _is_served: bool = false
var _current_state: CustomerState = null
var _state_map: Dictionary = {}

@onready var _states: Node = $States
@onready var _emote_sprite: Sprite2D = $EmoteSprite


func _ready() -> void:
	area_entered.connect(_on_area_entered)

	for child in _states.get_children():
		child.transition_requested.connect(_on_transition_requested)
		if child is CustomerHappy:
			_state_map[CustomerState.State.HAPPY] = child
		elif child is CustomerAnnoyed:
			_state_map[CustomerState.State.ANNOYED] = child
		elif child is CustomerAngry:
			_state_map[CustomerState.State.ANGRY] = child
			child.reached_end.connect(_on_angry_reached_end)


func initialize(start_x: float, counter_end_x: float) -> void:
	_start_x = start_x
	_counter_end_x = counter_end_x
	_change_state(CustomerState.State.HAPPY)


func _process(delta: float) -> void:
	position += direction * speed * delta

	var total_distance := _counter_end_x - _start_x
	var progress := 0.0
	if total_distance > 0.0:
		progress = clampf((position.x - _start_x) / total_distance, 0.0, 1.0)

	if _current_state and not _is_served:
		_current_state.update(delta, progress)

	if _is_served and position.x < exit_x:
		queue_free()


func _change_state(new_state: CustomerState.State) -> void:
	if not _state_map.has(new_state):
		return

	if _current_state:
		_current_state.exit()

	_current_state = _state_map[new_state]
	_current_state.enter()
	_emote_sprite.texture = _current_state.emote


func _on_transition_requested(next_state: CustomerState.State) -> void:
	_change_state(next_state)


func _on_angry_reached_end() -> void:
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
