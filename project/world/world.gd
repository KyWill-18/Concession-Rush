extends Node2D

const _ITEM_SCENE = preload("res://food/item.tscn")
const _CUSTOMER_SCENE = preload("res://customer/customer.tscn")
const _ITEM_SPAWN_OFFSET := Vector2(-100.0, -25.0)
const _STARTING_HEARTS := 3
const _POINTS_PER_SERVE := 10
const _POINTS_TO_WIN := 150
const _LANE_POSITIONS: Array[Vector2] = [
		Vector2(850, 230),
		Vector2(865, 345),
		Vector2(880, 450),
		Vector2(900, 575)
]

@onready var _customer_spawn_timer: Timer = $CustomerSpawnTimer
@onready var _spawn_points: Node2D = $CustomerSpawnPoints
@onready var _counter_end_points: Node2D = $CounterEndPoints
@onready var _hud: CanvasLayer = $HUD
@onready var _serve_sound: AudioStreamPlayer2D = $ServeSound
@onready var _gameplay_music: AudioStreamPlayer2D = $GameplayMusic
@onready var _heart_lost_sound: AudioStreamPlayer2D = $HeartLostSound
@onready var _worker: CharacterBody2D = $Worker

var _hearts := _STARTING_HEARTS
var _score := 0
var _game_over := false
var _current_lane: int = 0


func _ready() -> void:
	_worker.item_served.connect(_on_worker_item_served)
	_worker.up_pressed.connect(_on_worker_up_pressed)
	_worker.down_pressed.connect(_on_worker_down_pressed)
	_customer_spawn_timer.timeout.connect(_spawn_customer)
	_snap_to_lane()
	_hud.set_hearts(_hearts)
	_hud.set_score(_score)
	_gameplay_music.play()


func _on_worker_item_served(spawn_position: Vector2) -> void:
	var new_item: Area2D = _ITEM_SCENE.instantiate()
	new_item.global_position = spawn_position + _ITEM_SPAWN_OFFSET
	add_child(new_item)


func _spawn_customer() -> void:
	var new_customer: Customer = _CUSTOMER_SCENE.instantiate()
	new_customer.reached_counter.connect(_on_customer_reached_counter)
	new_customer.served.connect(_on_customer_served)

	var spawn_children := _spawn_points.get_children()
	var end_children := _counter_end_points.get_children()
	# Share one index across both marker groups so the customer's spawn and counter end
	# stay paired to the same lane.
	var random_index := randi_range(0, spawn_children.size() - 1)

	var chosen_spawn: Marker2D = spawn_children[random_index]
	var chosen_end: Marker2D = end_children[random_index]

	add_child(new_customer)

	var spawn_x := chosen_spawn.global_position.x
	new_customer.global_position = chosen_spawn.global_position

	new_customer.initialize(spawn_x, chosen_end.global_position.x)


func _on_customer_reached_counter() -> void:
	if _game_over:
		return

	_hearts -= 1
	_hud.set_hearts(_hearts)
	_heart_lost_sound.play()

	if _hearts <= 0:
		_end_game(false)


func _on_customer_served() -> void:
	if _game_over:
		return

	_score += _POINTS_PER_SERVE
	_hud.set_score(_score)
	_serve_sound.play()

	if _score >= _POINTS_TO_WIN:
		_end_game(true)


func _on_worker_up_pressed() -> void:
	if _current_lane > 0:
		_current_lane -= 1
		_snap_to_lane()


func _on_worker_down_pressed() -> void:
	if _current_lane < _LANE_POSITIONS.size() - 1:
		_current_lane += 1
		_snap_to_lane()


func _end_game(won: bool) -> void:
	if _game_over:
		return

	_game_over = true
	_customer_spawn_timer.stop()
	get_tree().paused = true

	if won:
		_hud.show_message("YOU WIN!")
	else:
		_hud.show_message("Game Over")


func _snap_to_lane() -> void:
	_worker.position = _LANE_POSITIONS[_current_lane]
